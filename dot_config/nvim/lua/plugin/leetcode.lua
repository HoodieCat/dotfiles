require('leetcode').setup({
  lang = 'cpp',
  injector = {
    ['cpp'] = {
      imports = { '#include <bits/stdc++.h>', 'using namespace std;' },
    },
  },
})
