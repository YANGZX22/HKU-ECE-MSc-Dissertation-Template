# Auto-regenerate the body word count (.wc) from the .tex on every build.
# texcount honours the %TC:ignore / %TC:endignore markers in main.tex, so only
# the main body (Chapters 1-6, excluding front matter, the count note itself, and
# the reference list) is counted. report.wc is \input by the document.
add_cus_dep('tex', 'wc', 0, 'texcount_rule');
sub texcount_rule {
    my $base = $_[0];
    system("perl \"texcount.pl\" -1 -sum -q -nocol \"$base.tex\" > \"$base.wc\"");
    return 0;
}
