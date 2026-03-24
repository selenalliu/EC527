void SOR(arr_ptr v, int *iterations)
{
  long int i, j;
  long int rowlen = get_arr_rowlen(v);
  data_t *data = get_array_start(v);
  double change, total_change = 1.0e10; /* start w/ something big */
  int iters = 0;

  while ((total_change / (double)(rowlen * rowlen)) > (double)TOL)
  {
    iters++;
    total_change = 0;
    for (i = 1; i < rowlen - 1; i++)
    {
      for (j = 1; j < rowlen - 1; j++)
      {
        change = data[i * rowlen + j] - .25 * (data[(i - 1) * rowlen + j] +
                                               data[(i + 1) * rowlen + j] +
                                               data[i * rowlen + j + 1] +
                                               data[i * rowlen + j - 1]);
        data[i * rowlen + j] -= change * OMEGA;
        if (change < 0)
        {
          change = -change;
        }
        total_change += change;
      }
    }
    if (abs(data[(rowlen - 2) * (rowlen - 2)]) > 10.0 * (MAXVAL - MINVAL))
    {
      printf("SOR: SUSPECT DIVERGENCE iter = %ld\n", iters);
      break;
    }
  }
  *iterations = iters;
  printf("    SOR() done after %d iters\n", iters);

  int i, j, redblack;
  long int ti;
  long int rowlen = get_arr_rowlen(v);
  data_t *data = get_array_start(v);
  double change, total_change = 1.0e10; /* start w/ something big */
  int iters = 0;

  ti = 0;
  redblack = 0;
  /* The while condition here tests the tolerance limit *only* when
     redblack is 0, which ensures we exit only after having done a
     full update (red + black) */
  while ((redblack == 1) || ((total_change / (double)(rowlen * rowlen)) > (double)TOL))
  {
    /* Reset sum of total change only when starting a black scan. */
    if (redblack == 0)
    {
      total_change = 0;
    }
    for (i = 1; i < rowlen - 1; i++)
    {
      /* The j loop needs to start at j=1 on row 0 and all even rows,
         and start at j=2 on odd rows; but when redblack is true it does
         just the opposite; and it always increments by 2. */
      for (j = 1 + ((i ^ redblack) & 1); j < rowlen - 1; j += 2)
      {
        change = data[i * rowlen + j] - .25 * (data[(i - 1) * rowlen + j] +
                                               data[(i + 1) * rowlen + j] +
                                               data[i * rowlen + j + 1] +
                                               data[i * rowlen + j - 1]);
        data[i * rowlen + j] -= change * OMEGA;
        if (change < 0)
        {
          change = -change;
        }
        total_change += change;
        ti++;
      }
    }
    if (abs(data[(rowlen - 2) * (rowlen - 2)]) > 10.0 * (MAXVAL - MINVAL))
    {
      printf("SOR: SUSPECT DIVERGENCE iter = %ld\n", iters);
      break;
    }
    redblack ^= 1;
    iters++;
  }
  /* A "red scan" only updates half of the array, and likewise for a
     "black scan"; so we need to divide iters by 2 to convert our count of
     "reds+blacks" to a count of "full scans" */
  iters /= 2;
  *iterations = iters;
  printf("    SOR_redblack() done after %d iters\n", iters);
  /* printf("ti == %ld, per iter %ld\n", ti, ti/iters); */

  void SOR_ji(arr_ptr v, int *iterations)
  {
    long int i, j;
    long int rowlen = get_arr_rowlen(v);
    data_t *data = get_array_start(v);
    double change, total_change = 1.0e10; /* start w/ something big */
    int iters = 0;

    while ((total_change / (double)(rowlen * rowlen)) > (double)TOL)
    {
      iters++;
      total_change = 0;
      for (j = 1; j < rowlen - 1; j++)
      {
        for (i = 1; i < rowlen - 1; i++)
        {
          change = data[i * rowlen + j] - .25 * (data[(i - 1) * rowlen + j] +
                                                 data[(i + 1) * rowlen + j] +
                                                 data[i * rowlen + j + 1] +
                                                 data[i * rowlen + j - 1]);
          data[i * rowlen + j] -= change * OMEGA;
          if (change < 0)
          {
            change = -change;
          }
          total_change += change;
        }
      }
      if (abs(data[(rowlen - 2) * (rowlen - 2)]) > 10.0 * (MAXVAL - MINVAL))
      {
        printf("SOR_ji: SUSPECT DIVERGENCE iter = %d\n", iters);
        break;
      }
    }
    *iterations = iters;
    printf("    SOR_ji() done after %d iters\n", iters);
  }

  void SOR_blocked(arr_ptr v, int *iterations)
  {
    long int i, j, ii, jj;
    long int rowlen = get_arr_rowlen(v);
    data_t *data = get_array_start(v);
    double change, total_change = 1.0e10;
    int iters = 0;
    int k;

    if ((rowlen - 2) % (BLOCK_SIZE))
    {
      fprintf(stderr,
              "SOR_blocked: Total array size must be 2 more than a multiple of BLOCK_SIZE\n"
              "(because the top/right/left/bottom rows are not scanned)\n"
              "Make sure all coefficients A, B, and C are multiples of %d\n",
              BLOCK_SIZE);
      exit(-1);
    }

    while ((total_change / (double)(rowlen * rowlen)) > (double)TOL)
    {
      iters++;
      total_change = 0;
      for (ii = 1; ii < rowlen - 1; ii += BLOCK_SIZE)
      {
        for (jj = 1; jj < rowlen - 1; jj += BLOCK_SIZE)
        {
          for (i = ii; i < ii + BLOCK_SIZE; i++)
          {
            for (j = jj; j < jj + BLOCK_SIZE; j++)
            {
              change = data[i * rowlen + j] - .25 * (data[(i - 1) * rowlen + j] +
                                                     data[(i + 1) * rowlen + j] +
                                                     data[i * rowlen + j + 1] +
                                                     data[i * rowlen + j - 1]);
              data[i * rowlen + j] -= change * OMEGA;
              if (change < 0)
              {
                change = -change;
              }
              total_change += change;
            }
          }
        }
      }
      if (abs(data[(rowlen - 2) * (rowlen - 2)]) > 10.0 * (MAXVAL - MINVAL))
      {
        printf("SOR_blocked: SUSPECT DIVERGENCE iter = %d\n", iters);
        break;
      }
    }
    *iterations = iters;
    printf("    SOR_blocked() done after %d iters\n", iters);
  } /* End of SOR_blocked */

  test_mmm_block.c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <time.h>
#include <math.h>

#define CPNS 2.0 /* Cycles per nanosecond -- Adjust to your computer, \
                    for example a 3.2 GhZ GPU, this would be 3.2 */

/* We want to test a wide range of work sizes. We will generate these
   using the quadratic formula:  A x^2 + B x + C                     */
#define A 0  /* coefficient of x^2 */
#define B 64 /* coefficient of x */
#define C 64 /* constant term */

#define NUM_TESTS 40 /* Number of different sizes to test */

#define OPTIONS 1
#define IDENT 0

#define BLOCK_SIZE 16

      typedef double data_t;

  /* Create abstract data type for matrix */
  typedef struct
  {
    long int len;
    data_t *data;
  } matrix_rec, *matrix_ptr;

  /* Prototypes */
  int clock_gettime(clockid_t clk_id, struct timespec * tp);
  matrix_ptr new_matrix(long int row_len);
  int set_matrix_row_length(matrix_ptr m, long int row_len);
  long int get_matrix_row_length(matrix_ptr m);
  int init_matrix(matrix_ptr m, long int row_len);
  int zero_matrix(matrix_ptr m, long int row_len);
  void mmm_ijk(matrix_ptr a, matrix_ptr b, matrix_ptr c);
  void mmm_kij(matrix_ptr a, matrix_ptr b, matrix_ptr c);
  void mmm_jki(matrix_ptr a, matrix_ptr b, matrix_ptr c);

  void block_ijk(matrix_ptr a, matrix_ptr b, matrix_ptr c);
  void block_kij(matrix_ptr a, matrix_ptr b, matrix_ptr c);
  void block_jki(matrix_ptr a, matrix_ptr b, matrix_ptr c);

  /* -=-=-=-=- Time measurement by clock_gettime() -=-=-=-=- */
  /*
    As described in the clock_gettime manpage (type "man clock_gettime" at the
    shell prompt), a "timespec" is a structure that looks like this:

          struct timespec {
            time_t   tv_sec;   // seconds
            long     tv_nsec;  // and nanoseconds
          };
   */

  double interval(struct timespec start, struct timespec end)
  {
    struct timespec temp;
    temp.tv_sec = end.tv_sec - start.tv_sec;
    temp.tv_nsec = end.tv_nsec - start.tv_nsec;
    if (temp.tv_nsec < 0)
    {
      temp.tv_sec = temp.tv_sec - 1;
      temp.tv_nsec = temp.tv_nsec + 1000000000;
    }
    return (((double)temp.tv_sec) + ((double)temp.tv_nsec) * 1.0e-9);
  }
  /*
       This method does not require adjusting a #define constant

    How to use this method:

        struct timespec time_start, time_stop;
        clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
        // DO SOMETHING THAT TAKES TIME
        clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
        measurement = interval(time_start, time_stop);

   */

  /* -=-=-=-=- End of time measurement declarations =-=-=-=- */

  /* This routine "wastes" a little time to make sure the machine gets
     out of power-saving mode (800 MHz) and switches to normal speed. */
  double wakeup_delay()
  {
    double meas = 0;
    int i, j;
    struct timespec time_start, time_stop;
    double quasi_random = 0;
    clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
    j = 100;
    while (meas < 1.0)
    {
      for (i = 1; i < j; i++)
      {
        /* This iterative calculation uses a chaotic map function, specifically
           the complex quadratic map (as in Julia and Mandelbrot sets), which is
           unpredictable enough to prevent compiler optimisation. */
        quasi_random = quasi_random * quasi_random - 1.923432;
      }
      clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
      meas = interval(time_start, time_stop);
      j *= 2; /* Twice as much delay next time, until we've taken 1 second */
    }
    return quasi_random;
  }

  /*****************************************************************************/
  int main(int argc, char *argv[])
  {
    int OPTION;
    struct timespec time_start, time_stop;
    double time_stamp[OPTIONS][NUM_TESTS];
    double wakeup_answer;
    long int x, n, alloc_size;

    x = NUM_TESTS - 1;
    alloc_size = A * x * x + B * x + C;

    printf("Dense MMM tests \n\n");

    wakeup_answer = wakeup_delay();

    printf("Doing MMM with ijk blocking,\n");
    printf("for %d different matrix sizes from %d to %d with block size %d\n",
           NUM_TESTS, C, alloc_size, BLOCK_SIZE);
    printf("This may take a while!\n\n");

    /* declare and initialize the matrix structure */
    matrix_ptr a0 = new_matrix(alloc_size);
    init_matrix(a0, alloc_size);
    matrix_ptr b0 = new_matrix(alloc_size);
    init_matrix(b0, alloc_size);
    matrix_ptr c0 = new_matrix(alloc_size);
    zero_matrix(c0, alloc_size);

    OPTION = 0;

    for (x = 0; x < NUM_TESTS && (n = A * x * x + B * x + C, n <= alloc_size); x++)
    {
      printf("iter %ld, size %ld\n", x, n);
      set_matrix_row_length(a0, n);
      set_matrix_row_length(b0, n);
      set_matrix_row_length(c0, n);
      clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
      block_ijk(a0, b0, c0);
      clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
      time_stamp[OPTION][x] = interval(time_start, time_stop);
    }

    //   OPTION++;
    //   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
    //     printf(" OPT %d, iter %ld, size %ld\n", OPTION, x, n);
    //     set_matrix_row_length(a0, n);
    //     set_matrix_row_length(b0, n);
    //     set_matrix_row_length(c0, n);
    //     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
    //     mmm_kij(a0, b0, c0);
    //     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
    //     time_stamp[OPTION][x] = interval(time_start, time_stop);
    //   }

    //   OPTION++;
    //   if (OPTIONS > 2) {
    //     for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
    //       printf(" OPT %d, iter %ld, size %ld\n", OPTION, x, n);
    //       set_matrix_row_length(a0, n);
    //       set_matrix_row_length(b0, n);
    //       set_matrix_row_length(c0, n);
    //       clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
    //       mmm_jki(a0, b0, c0);
    //       clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
    //       time_stamp[OPTION][x] = interval(time_start, time_stop);
    //     }
    //   }

    printf("Done collecting measurements.\n\n");

    printf("row_len, ijk\n");
    {
      int i, j;
      for (i = 0; i < NUM_TESTS; i++)
      {
        printf("%ld, ", A * i * i + B * i + C);
        for (j = 0; j < OPTIONS; j++)
        {
          if (j != 0)
          {
            printf(", ");
          }
          printf("%ld", (long int)((double)(CPNS) * 1.0e9 * time_stamp[j][i]));
        }
        printf("\n");
      }
    }
    printf("\n");

    printf("Wakeup delay computed: %g \n", wakeup_answer);
  } /* end main */

  /**********************************************/

  /* Create matrix of specified length */
  matrix_ptr new_matrix(long int row_len)
  {
    long int i;
    long int alloc;

    /* Allocate and declare header structure */
    matrix_ptr result = (matrix_ptr)malloc(sizeof(matrix_rec));
    if (!result)
      return NULL; /* Couldn't allocate storage */
    result->len = row_len;

    /* Allocate and declare array */
    if (row_len > 0)
    {
      alloc = row_len * row_len;
      data_t *data = (data_t *)calloc(alloc, sizeof(data_t));
      if (!data)
      {
        free((void *)result);
        printf("\n COULDN'T ALLOCATE %ld BYTES STORAGE \n",
               alloc * sizeof(data_t));
        return NULL; /* Couldn't allocate storage */
      }
      result->data = data;
    }
    else
    {
      result->data = NULL;
    }

    return result;
  }

  /* Set length of matrix */
  int set_matrix_row_length(matrix_ptr m, long int row_len)
  {
    m->len = row_len;
    return 1;
  }

  /* Return length of matrix */
  long int get_matrix_row_length(matrix_ptr m)
  {
    return m->len;
  }

  /* initialize matrix */
  int init_matrix(matrix_ptr m, long int row_len)
  {
    long int i;

    if (row_len > 0)
    {
      m->len = row_len;
      for (i = 0; i < row_len * row_len; i++)
      {
        m->data[i] = (data_t)(i);
      }
      return 1;
    }
    else
      return 0;
  }

  /* initialize matrix */
  int zero_matrix(matrix_ptr m, long int row_len)
  {
    long int i, j;

    if (row_len > 0)
    {
      m->len = row_len;
      for (i = 0; i < row_len * row_len; i++)
      {
        m->data[i] = (data_t)(IDENT);
      }
      return 1;
    }
    else
      return 0;
  }

  data_t *get_matrix_start(matrix_ptr m)
  {
    return m->data;
  }

  /*************************************************/
  /* blocking */
  void block_ijk(matrix_ptr a, matrix_ptr b, matrix_ptr c)
  {
    long int i, j, k, jj, kk;
    long int length = get_matrix_row_length(a);
    data_t *a0 = get_matrix_start(a);
    data_t *b0 = get_matrix_start(b);
    data_t *c0 = get_matrix_start(c);
    data_t sum;

    long int en = BLOCK_SIZE * (length / BLOCK_SIZE);

    for (kk = 0; kk < en; kk += BLOCK_SIZE)
    {
      for (jj = 0; jj < en; jj += BLOCK_SIZE)
      {
        for (i = 0; i < length; i++)
        {
          for (j = jj; j < jj + BLOCK_SIZE; j++)
          {
            sum = IDENT;
            for (k = kk; k < kk + BLOCK_SIZE; k++)
            {
              sum += a0[i * length + k] * b0[k * length + j];
            }
            c0[i * length + j] += sum;
          }
        }
      }
    }
  }

  /* mmm */
  void mmm_ijk(matrix_ptr a, matrix_ptr b, matrix_ptr c)
  {
    long int i, j, k;
    long int length = get_matrix_row_length(a);
    data_t *a0 = get_matrix_start(a);
    data_t *b0 = get_matrix_start(b);
    data_t *c0 = get_matrix_start(c);
    data_t sum;

    for (i = 0; i < length; i++)
    {
      for (j = 0; j < length; j++)
      {
        sum = IDENT;
        for (k = 0; k < length; k++)
        {
          sum += a0[i * length + k] * b0[k * length + j];
        }
        c0[i * length + j] += sum;
      }
    }
  }

  /* mmm */
  void mmm_kij(matrix_ptr a, matrix_ptr b, matrix_ptr c)
  {
    long int i, j, k;
    long int length = get_matrix_row_length(a);
    data_t *a0 = get_matrix_start(a);
    data_t *b0 = get_matrix_start(b);
    data_t *c0 = get_matrix_start(c);
    data_t r;

    for (k = 0; k < length; k++)
    {
      for (i = 0; i < length; i++)
      {
        r = a0[i * length + k];
        for (j = 0; j < length; j++)
        {
          c0[i * length + j] += r * b0[k * length + j];
        }
      }
    }
  }

  /* mmm */
  void mmm_jki(matrix_ptr a, matrix_ptr b, matrix_ptr c)
  {
    long int i, j, k;
    long int length = get_matrix_row_length(a);
    data_t *a0 = get_matrix_start(a);
    data_t *b0 = get_matrix_start(b);
    data_t *c0 = get_matrix_start(c);
    data_t r;

    for (j = 0; j < length; j++)
    {
      for (k = 0; k < length; k++)
      {
        r = b0[k * length + j];
        for (i = 0; i < length; i++)
        {
          c0[i * length + j] += a0[i * length + k] * r;
        }
      }
    }
  }

  section .text
      global _start

  _start:
      xor eax,eax
      push eax    ; //pushes 0 on the stack, this will be our string terminator
      push 0x68732f2f ; //pushes the string "//sh" on the stack
      push 0x6e69622f ; //pushes the string "/bin" on the stack
      mov al,11 ; //sys_execve syscall number, set execve syscall number in eax
      mov ebx,esp ; //set ebx to point to the string on the stack, set /bin//sh as an argument
      xor ecx,ecx ; //no arguments for execve, clear optional parameters
      xor edx,edx 
      int 0x80 ; //call kernel, execute the command in ebx (execve syscall)