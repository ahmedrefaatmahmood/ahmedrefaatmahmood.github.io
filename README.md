# Ahmed R. Mahmood's website

This repository is the one source for both copies of the site:

- GitHub: https://ahmedrefaatmahmood.github.io/ (updates by itself after each push to `master`)
- UW–Madison: https://pages.cs.wisc.edu/~amahmood8/ (updates when you run the command below)

To update the UW copy, sign in to a CS Linux machine and run:

    curl -fsSL https://raw.githubusercontent.com/ahmedrefaatmahmood/ahmedrefaatmahmood.github.io/master/update-uw-site.sh | bash

The UW copy leaves out homepage lines marked `data-github-only` (the links to the UW site itself).

The site is `index.html`, `ahmed.jpg` and `courses/` (CS 544 and CS 564). The script copies only those.
`cs544/` and `564/` only forward old links to the new folder. They, `cs182summer2017/`, `cs381spring2016/` and the other older pages stay on GitHub only.
