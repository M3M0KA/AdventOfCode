#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static bool seen[100000];
static long long total = 0;

static void add(long long v) {
  if (v >= 0 && v < 100000 && !seen[v]) {
    seen[v] = true;
    total += v;
  }
}

static long long apply(long long v, const char *op) {
  char b[32];

  if (op[0] == '*') {
    return v * atoi(op + 1);
  }
  if (op[0] == '/') {
    return v / atoi(op + 1);
  }
  if (op[0] == 'b') {
    return v / 10;
  }
  if (op[0] == 'o') {
    sprintf(b, "%llo", (unsigned long long)v);
    return atoll(b);
  }
  if (op[1] == '-') {
    sprintf(b, "%lld", v);
    for (int i = 0; b[i]; i++) {
      if (b[i] == op[0]) {
        b[i] = op[3];
      }
    }
    return atoll(b);
  }
  return v * 10 + atoi(op);
}

int main(int argc, char **argv) {
  char def[] = "[*5] [oct] [7] [0->9] [bksp] [8] [1->9] [/3] [*6]";
  char *input = argc > 1 ? argv[1] : def;
  char *ops[64];
  int nops = 0;

  for (char *t = strtok(input, " []"); t && nops < 64; t = strtok(NULL, " []")) {
    ops[nops++] = t;
  }

  add(0);
  for (int i = 0; i < nops; i++) {
    long long v1 = apply(0, ops[i]);
    add(v1);
    for (int j = 0; j < nops; j++) {
      long long v2 = apply(v1, ops[j]);
      add(v2);
      for (int k = 0; k < nops; k++) {
        add(apply(v2, ops[k]));
      }
    }
  }

  printf("%lld\n", total);
  return 0;
}
