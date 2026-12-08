# YARD TomDoc

[Documentation](https://rubydoc.info/gems/yard-tomdoc) /
[Issues](https://github.com/rubyworks/yard-tomdoc/issues) /
[Source Code](https://github.com/rubyworks/yard-tomdoc)

[![Gem Version](https://badge.fury.io/rb/yard-tomdoc.svg)](https://rubygems.org/gems/yard-tomdoc)
[![CI](https://github.com/rubyworks/yard-tomdoc/actions/workflows/ci.yml/badge.svg)](https://github.com/rubyworks/yard-tomdoc/actions/workflows/ci.yml)


## Description

Implements [TomDoc](http://tomdoc.org) syntax for YARD. 'Nuff said.


## Instruction

Since `yard-tomdoc` is a standard YARD plugin, utilize it with yard's
`--plugin` option.

    $ yard --plugin tomdoc [...]

Or put the option in the project's `.yardopts` file.

YARD TomDoc needs YARD 0.9 or later and Ruby 3.1 or later.


## Limitations

Before you use yard-tomdoc you should read [Loren Segal's blog post](http://gnuu.org/2010/05/12/whats-missing-from-tomdoc/)
about the differences between YARD and TomDoc syntax. But note that the YARD
TomDoc plugin now supports a superset of TomDoc's syntax which provides additional
YARD functionality via *cap-tags*. For example using `Author: James Dean` in the
documentation is equivalent to using `@author James Dean` in regular YARD syntax.
Support is limited, but it opens up much more of YARD's goodness to TomDoc
users than Loren's blog post suggests.


## Acknowledgements

Huge thanks to Loren Segal, the creator of YARD and the original author of this
plugin. Without his patient assistance and coding genius, this library would not
have been possible.


## Licensing

YARD TomDoc is copyrighted open-source software.

Copyright (c) 2010 Rubyworks. All rights reserved.

YARD TomDoc can be modified and redistributed in accordance with the terms
of the **MIT** license.

See the `LICENSE.txt` file for details.
