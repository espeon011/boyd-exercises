// 以下に対応するためのパッチ
// - 見出し中の数式・強調・リンク等が HTML 出力で消える (Haita 0.4.0 現在)
// - H3 に id が付かない
// - PDF 出力でラベルへのリンクにリンク先の見出し番号が上付きで付く
//
// #show: rich-heading, #show: exercise-link を, 対象の見出し・リンクより前に書く.

// "Exercise N.M" の見出し (level 2 以下) に id="ex-N-M" を付ける (Pagefind のサブ結果とディープリンク用).
#let rich-heading(body) = {
  show heading: h => context if target() == "html" and h.level >= 2 {
    let head = h.body.at("children", default: (h.body,)).first()
    let m = head.at("text", default: "").match(regex("^Exercise (\d+)\.(\d+)"))
    let attrs = if m == none { (:) } else { (id: "ex-" + m.captures.join("-")) }
    html.elem("h" + str(h.level + 1), attrs: attrs, h.body)
  } else {
    h
  }
  body
}

// PDF 出力で, 演習問題へのリンク (ラベルが ex- で始まるもの) に見出し番号を上付きで付けない.
// Haita はリンク先がラベルのときだけ番号を付けるので, 同じ場所を指す location へのリンクに差し替える.
#let exercise-link(body) = {
  show link: it => context if (
    target() == "paged" and type(it.dest) == label and str(it.dest).starts-with("ex-")
  ) {
    link(locate(it.dest), it.body)
  } else {
    it
  }
  body
}
