Bool IsValidPeriod(U32 line_start, U32 line_len, U32 period, U8 *input) {
  for (U32 r = 0; r < period; r++) {
    U8 expected = 0;
    for (U32 pos = r; pos < line_len; pos += period) {
      U8 c = input[line_start + pos];
      if (c == 63) {
        continue;
      }
      if (expected == 0) {
        expected = c;
      } else if (c != expected) {
        return FALSE;
      }
    }
  }

  return TRUE;
}

U32 FindNextNewLine(U32 start_index, U32 n, U8 *input) {
  for (U32 i = start_index; i < n; i++) {
    if (input[i] == 10) {
      return i;
    }
  }

  return n;
}

U8 *InputNoNewlines(U8 *input) {
  U32 n = StrLen(input);

  U32 count = 0;
  for (U32 i = 0; i < n; i++) {
    if (input[i] == 10) {
      count++;
    }
  }

  U8 *new = MAlloc(n - count + 1);

  U32 count1 = 0;
  for (U32 i = 0; i < n; i++) {
    if (input[i] == 10 || input[i] == 13) {
      continue;
    } else {
      new[count1] = input[i];
      count1++;
    }
  }

  new[n - count] = 0;

  return new;
}

U0 Main()
{
  U8 *input = "rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r";
  input = InputNoNewlines(input);

  U32 n = StrLen(input);
  U32 last_index = 0;
  U32 count = 0;

  while (last_index < n) {
    U32 new_line = FindNextNewLine(last_index, n, input);
    U32 line_len = new_line - last_index;

    if (line_len > 0) {
      for (U32 len = 1; len <= line_len; len++) {
        if (IsValidPeriod(last_index, line_len, len, input)) {
          count += len;
          break;
        }
      }
    }

    last_index = new_line + 1;
  }

  "%d\n", count;
}

Main;
