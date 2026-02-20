# Translation Table

Japanese-to-English translations for comments and text found in CNS, CMD, DEF, and config files.

---

## Readme.txt (Original Japanese)

### Basic Controls
| Japanese | English |
|----------|---------|
| 弱パンチ | Light Punch |
| 強パンチ | Hard Punch |
| 弱キック | Light Kick |
| 強キック | Hard Kick |
| 挑発 | Taunt |

### System (Advanced Mode)
| Japanese | English |
|----------|---------|
| ダッシュ | Running |
| バックステップ | Back Step |
| 小ジャンプ | Small Jump |
| 中ジャンプ | Average Jump |
| 大ジャンプ | Big Jump |
| 回避動作 | Emergency Evade |
| 吹っ飛ばし攻撃 | Strike Attack |
| ＧＣ緊急回避 | GC Emergency Escape |
| ＧＣ攻撃 | GC Strike Attack |
| 受け身 | Break Fall |
| MAX発動 | Maximum Mode |
| 超必殺技 | Super Arts |
| MAX超必殺技 | Max Super Arts |

### System (Extra Mode)
| Japanese | English |
|----------|---------|
| フロントステップ | Ground Step |
| 避け動作 | Emergency Escape |
| 避け攻撃 | Escape Attack |
| パワー溜め | Charge Power |

### Throws
| Japanese | English |
|----------|---------|
| 鬼はりて | Oni Harite |
| さいれんと投げ | Silent Throw |
| 燕落とし | Tsubame Otoshi (air throw) |

### Special / Super Moves
| Japanese | English |
|----------|---------|
| 燕翼 | Tsubame Yoku |
| 虎煌拳 | Ko Ou Ken |
| 雷煌拳 | Raioh-Ken |
| 飛燕疾風拳（ユリちょうナックル） | Hien Shippu Ken (Yuri-cho Knuckle) |
| 飛燕旋風脚（ユリちょう回し蹴り） | Hien Senpuu Kyaku (Yuri-cho Spinning Kick) |
| 砕破 | Saiha |
| 空牙（ユリちょうアッパー） | Kuuga (Yuri-cho Upper) |
| 裏空牙（ダブルユリちょうアッパー） | Ura Kuuga (Double Yuri-cho Upper) |
| 百烈びんた | Hyakuretsu Binta |
| 覇王翔吼拳 | Haou Shou Ko Ken |
| 飛燕鳳凰脚 | Hien Hou Ou Kyaku |
| 飛燕烈孔 | Hien Rekkou |
| 滅鬼斬空牙（芯！ちょうアッパー） | Metsuki Zan Kuuga (Core! Cho Upper) |

### Notes (備考)
| Japanese | English |
|----------|---------|
| SNK-common.cns[Statedef 5900]の数値部分を変更することでシステムを変更することが出来ます。 | You can change the system by modifying the values in SNK-common.cns [Statedef 5900]. |
| モードセレクト有り | Mode selection available |
| モードセレクト無しでシステム固定 | System fixed without mode selection |
| アドヴァンストモード | Advanced mode |
| エキストラモード | Extra mode |
| config.txtの変数部分を変更することで特殊ゲージ位置を設定することが出来ます。 | You can set the special gauge position by changing the variable section in config.txt. |
| キャラクターセレクト時にStartを押しながら決定で裏バージョンに変わります。 | Hold Start when selecting the character to switch to the Another version. |

### Update History (更新履歴)
| Japanese | English |
|----------|---------|
| 更新履歴 | Update History |
| 公開 | Release |

### Future Plans (今後の予定)
| Japanese | English |
|----------|---------|
| 今後の予定 | Future Plans |
| ＡＩの追加 | AI addition |
| KOF98UM要素（キャラの性能のみ） | KOF98UM elements (character performance only) |

### Creator Notes (戯言)
| Japanese | English |
|----------|---------|
| 戯言 | Ramblings / Creator Notes |
| ブライアンでKOF98のシステムを構築したので過去に作った2002風のものをベースに。 | Built the KOF98 system with Brian, so based it on a past 2002-style version. |
| 着手当初は簡単に出来ると思ってましたが性能が別物なのでほぼ作り直しでした。 | I thought it would be easy at first, but the specs were different so I had to rebuild almost everything. |
| 当然のことながら改変改造等はお好きなように。 | Of course, feel free to modify and edit as you like. |

---

## kof98_yuri-C.txt (Constants)

### Section Headers
| Japanese | English |
|----------|---------|
| 基本設定 | Basic settings |

### [Data] Comments
| Japanese | English |
|----------|---------|
| 体力ゲージ、上限値（デフォルト：1000） | Life gauge, max value (default: 1000) |
| パワーゲージ、デフォルト：1000 | Power gauge, default: 1000 |
| 攻撃力（％） | Attack power (%) |
| 防御力（％） | Defense (%) |
| 空中コンボ修正率（％） | Air combo correction rate (%) |
| ダウン時間 | Knockdown time |
| 空中コンボ | Air juggle |
| 初期ヒットスパーク番号 | Initial hit spark number |
| 初期ガードスパーク番号 | Initial guard spark number |
| ＫＯボイスエコー（0:OFF、1:ON） | KO voice echo (0: OFF, 1: ON) |
| キャラボイスボリューム値 | Character voice volume |

### [Size] Comments
| Japanese | English |
|----------|---------|
| 水平サイズ倍率 | Horizontal size scale |
| 垂直サイズ倍率 | Vertical size scale |
| キャラ幅（地上、後ろ側） | Character width (ground, back) |
| キャラ幅（地上、前側） | Character width (ground, front) |
| キャラ幅（空中、後ろ側） | Character width (air, back) |
| キャラ幅（空中、前側） | Character width (air, front) |
| キャラ幅（ｚ軸） | Character width (z-axis) |
| キャラの高さ（ジャンプで飛び越せる高さ） | Character height (jump-over height) |
| 頭部座標 | Head position |
| 体中心部座標 | Body center position |
| キャラの影・オフセット値 | Character shadow offset |

### [Velocity] Comments
| Japanese | English |
|----------|---------|
| 前進速度 | Walk forward speed |
| 後退速度 | Walk back speed |
| 前ダッシュ速度（y<0の場合、ホップステップ） | Forward dash speed (hop step when y<0) |
| バックステップ速度（y=0の場合、走り） | Back step speed (run when y=0) |
| 垂直ジャンプ速度 | Neutral jump speed |
| 後方ジャンプ速度 | Back jump speed |
| 前方ジャンプ速度 | Forward jump speed |
| 後方ジャンプ速度（ダッシュ中） | Back jump speed (during dash) |
| 前方ジャンプ速度（ダッシュ中） | Forward jump speed (during dash) |
| 空中垂直ジャンプ速度 | Air neutral jump speed |
| 空中後方ジャンプ速度 | Air back jump speed |
| 空中前方ジャンプ速度 | Air forward jump speed |

### [Movement] Comments
| Japanese | English |
|----------|---------|
| 空中ジャンプ回数 | Number of air jumps |
| 空中ジャンプ最低高度 | Minimum air jump height |
| キャラ重力加速度 | Character gravity |
| 摩擦係数（立ち状態） | Friction (standing) |
| 摩擦係数（しゃがみ状態） | Friction (crouching) |

### Victory Quotes (ja.Quotes)
| Japanese | English |
|----------|---------|
| チームワークは抜群ね！女性チームとは何度戦っても勉強になるわ！ | Our teamwork is great! I always learn something fighting the Women's Team! |
| 勝負は勝負！負けたからってスネちゃダメよ！ | A match is a match! Don't sulk just because you lost! |
| リラックス、リラックス！そんなに肩に力入れてたら、そりゃ負けちゃうわよね | Relax, relax! If you're that tense, no wonder you lost! |
| 私を知らないなんて、無知にもほどがあるわよ！もー全く勉強不足だぞ！！ | Not knowing me? That's beyond ignorant! You're so undereducated!! |
| 極限流は私がつぐわ！お兄ちゃん達には負けないッチよ！ | I'll carry on Kyokugenryu! I won't lose to my big brothers! |

### Variable Table (変数表)
| Japanese | English |
|----------|---------|
| 変数表 | Variable table |
| キャラクター用 var(10-29)&var(59) | Character vars (10-29) & var(59) |
| var(10) : 先行入力 | var(10): Input buffer |
| var(11) : 避け攻撃フラグ | var(11): Escape attack flag |
| var(12) : 経過時間計測 | var(12): Elapsed time counter |
| var(13) : スロー処理 | var(13): Slow processing |
| var(14) : ヒット数カウント1 | var(14): Hit count 1 |
| var(15) : ヒット数カウント2 | var(15): Hit count 2 |
| Var(16) : 飛燕烈孔判別（種類、回数） | Var(16): Hien Rekkou type/count |
| Var(17) : KOボイス | Var(17): KO voice |
| Var(18) : ヘルパージャグルリセット | Var(18): Helper juggle reset |
| Var(19) : モード判別（0:表 1:裏） | Var(19): Mode (0: Normal 1: Another) |
| Var(20) : 勝利演出 | Var(20): Victory sequence |
| var(29) : 脱衣KOフラグ | var(29): Strip KO flag |
| Var(59) : ＣＰＵ判別 | Var(59): CPU flag |

---

## KOF98-common.cns

### System Variables
| Japanese | English |
|----------|---------|
| 特殊システム用 var(30-50)&fvar(0-4) | Special system vars (30-50) & fvar(0-4) |
| var(30) : システム判別（1:アドヴァンスト 2:エクストラ） | var(30): System (1: Advanced 2: Extra) |
| var(31) : 特殊ジャンプフラグ | var(31): Special jump flag |
| var(32) : ジャンプ種類管理 | var(32): Jump type control |
| var(33) : 投げ抜けコマンド入力フラグ | var(33): Throw escape input flag |
| var(34) : カウンターヒット用フラグ | var(34): Counter hit flag |
| var(35) : カウンターヒット表示フラグ | var(35): Counter hit display flag |
| var(36) : エクストラゲージMAX終了 | var(36): Extra gauge MAX end |
| var(37) : 気絶値 | var(37): Stun value |
| var(38) : 気絶値回復カウント | var(38): Stun recovery count |
| var(39) : 気絶用耐久値 | var(39): Stun durability |
| var(40) : キャンセル判定 | var(40): Cancel type |
| var(41) : 勝利演出表示キャラクター設定 | var(41): Victory display character |
| var(42) : 特殊ゲージ位置（Ｘ軸） | var(42): Power gauge X position |
| var(43) : 特殊ゲージ位置（Ｙ軸） | var(43): Power gauge Y position |
| Var(44) : 勝利メッセージ | Var(44): Victory message |
| Var(45) : 気絶時間 | Var(45): Stun duration |
| Var(46) : ガードクラッシュ値 | Var(46): Guard crush value |
| var(47) : モード判別（0:無し 1:パワーMAXモード） | var(47): Mode (0: none 1: MAX) |
| var(48) : ガードクラッシュ値回復カウント | var(48): Guard crush recovery count |
| var(49) : ガードクラッシュ値回復上限 | var(49): Guard crush recovery max |
| var(50) : ワイド設定 | var(50): Wide setting |
| var(51) : 勝敗数判定 | var(51): Win/loss count |
| fvar(0) : 特殊モード時間計測 | fvar(0): Special mode timer |
| fvar(1) : エクストラゲージ管理 | fvar(1): Extra gauge control |
| fvar(2) : 気絶耐久値補正 | fvar(2): Stun durability correction |
| fvar(3) : GetHitVar(Xvel) | fvar(3): GetHitVar(Xvel) |
| fvar(4) : コーナープッシュ処理 | fvar(4): Corner push handling |

---

## config.txt

| Japanese | English |
|----------|---------|
| 変更不可 ***Do not change the above description*** | Do not change (above) |
| 変更不可 ***Do not change the description below*** | Do not change (below) |
| システム設定 | System settings |
| -1:セレクト有り | -1: Selection available |
| 1～2:システムセレクト固定(1:アドバンストモード 2:エクストラモード） | 1-2: System fixed (1: Advanced 2: Extra) |
| 数値部分を変更することでシステムの設定をすることが出来ます。 | You can set the system by changing the numerical value. |
| 勝利画面のキャラクター表示画像設定 | Victory screen character display image settings |
| 勝利画面のキャラクターの画像が変わります。 | The character image on the victory screen will change. |
| Ver.別画面演出用設定 | Version-specific screen production settings |
| 特殊ゲージ位置設定 | Power gauge position setting |
| 該当ではない方の記述を";"でコメントアウトすることによりVer対応することが出来ます。 | You can make it version-compatible by commenting out the non-applicable line with ";". |
| （Ver違いの場合は本体がエラー落ちします。） | (If the version differs, the game will crash.) |
| Varの数値を弄ることによりパワーゲージ位置の設定することが出来ます。 | You can set the power gauge position by changing the Var value. |
| 【X軸】 +：中央、-：外側　【Y軸】 +：下側、-：上側 | [X-axis] +: Center, -: Outside [Y-axis] +: Bottom, -: Top |

---

## kof98_yuri.cmd

| Japanese | English |
|----------|---------|
| キャンセル設定 | Cancel settings |
| キャンセル設定リセット | Cancel setting reset |
| スーパーキャンセル | Super cancel |
| ダッシュキャンセル | Dash cancel |
| 特殊技キャンセル | Special move cancel |
| CPU Function | CPU Function |
| Super Arts | Super Arts |
| 覇王翔吼拳【MAX版】 | Haou Shou Ko Ken [MAX] |
| 覇王翔吼拳・強【ノーマル版】 | Haou Shou Ko Ken Strong [Normal] |
| 覇王翔吼拳・弱【ノーマル版】 | Haou Shou Ko Ken Weak [Normal] |
| 飛燕鳳凰脚・強【MAX】 | Hien Hou Ou Kyaku Strong [MAX] |
| 飛燕鳳凰脚・弱【MAX】 | Hien Hou Ou Kyaku Weak [MAX] |
| 飛燕鳳凰脚・強【ノーマル版】 | Hien Hou Ou Kyaku Strong [Normal] |
| 飛燕鳳凰脚・弱【ノーマル版】 | Hien Hou Ou Kyaku Weak [Normal] |
| 飛燕烈孔／滅鬼斬空牙【MAX版】 | Hien Rekkou / Metsuki Zan Kuuga [MAX] |
| 飛燕烈孔／滅鬼斬空牙【ノーマル版】 | Hien Rekkou / Metsuki Zan Kuuga [Normal] |
| 百烈びんた・弱 | Hyakuretsu Binta Weak |
| 百烈びんた・強 | Hyakuretsu Binta Strong |
| 空牙（ユリちょうアッパー）・弱 | Kuuga Weak |
| 空牙（ユリちょうアッパー）・強 | Kuuga Strong |
| 裏空牙（ダブルユリちょうアッパー） | Ura Kuuga |
| 虎煌拳・弱 | Ko Ou Ken Weak |
| 虎煌拳・強 | Ko Ou Ken Strong |
| 雷煌拳・弱 | Raioh-Ken Weak |
| 雷煌拳・強 | Raioh-Ken Strong |
| 砕破・弱 | Saiha Weak |
| 砕破・強 | Saiha Strong |
| 飛燕疾風拳（ユリちょうナックル）・弱 | Hien Shippu Ken Weak |
| 飛燕疾風拳（ユリちょうナックル）・強 | Hien Shippu Ken Strong |
| 飛燕旋風脚（ユリちょう回し蹴り）・弱 | Hien Senpuu Kyaku Weak |
| 飛燕旋風脚（ユリちょう回し蹴り）・強 | Hien Senpuu Kyaku Strong |
| パワーため | Charge power |
| パワーMAXモード発動 | Power MAX mode activation |
| 鬼はりて（Ｐ通常投げ） | Oni Harite (P normal throw) |
| さいれんと投げ（Ｋ通常投げ） | Silent Throw (K normal throw) |
| 燕落し（空中投げ） | Tsubame Otoshi (air throw) |
| 地上ふっとばし攻撃 | Ground strike attack |
| 空中ふっとばし攻撃 | Air strike attack |
| ガードキャンセル緊急回避動作（前・後） | Guard cancel emergency evade |
| ガードキャンセル吹っ飛ばし攻撃 | Guard cancel strike attack |
| 緊急回避動作（前） | Emergency evade (forward) |
| 緊急回避動作（後） | Emergency evade (back) |
| 攻撃避け | Attack dodge |
| 燕翼（→＋A） | Tsubame Yoku (Fwd+A) |
| 挑発 | Taunt |
| 弱パンチ | Light punch |
| 弱キック | Light kick |
| 強パンチ | Hard punch |
| 強キック | Hard kick |
| しゃがみ弱パンチ | Crouch light punch |
| しゃがみ強パンチ | Crouch hard punch |
| しゃがみ弱キック | Crouch light kick |
| しゃがみ強キック | Crouch hard kick |
| ジャンプ弱パンチ | Jump light punch |
| ジャンプ強パンチ | Jump hard punch |
| ジャンプ弱キック | Jump light kick |
| ジャンプ強キック | Jump hard kick |

---

## kof98_yuri-N.cns

| Japanese | English |
|----------|---------|
| ダッシュ | Dash |
| 停止 | Stop |
| バックステップ | Back step |
| 開始 | Start |
| フロントステップ | Front step |
| グランドフロントステップ | Ground front step |

---

## kof98_yuri-S.cns

| Japanese | English |
|----------|---------|
| 虎煌拳・弱 | Ko Ou Ken Weak |
| 虎煌拳・強 | Ko Ou Ken Strong |
| 避け攻撃フラグ | Escape attack flag |
| 雷煌拳・弱 | Raioh-Ken Weak |
| 雷煌拳・強 | Raioh-Ken Strong |
| 空牙（ユリちょうアッパー）・弱 | Kuuga Weak |
| 空牙（ユリちょうアッパー）・強 | Kuuga Strong |

---

## kof98_yuri-H.cns

| Japanese | English |
|----------|---------|
| 飛燕鳳凰脚（ノーマル版） | Hien Hou Ou Kyaku (Normal) |
| 開始動作・弱 | Start motion Weak |
| 開始動作・強 | Start motion Strong |

---

## kof98_yuri.air

| Japanese | English |
|----------|---------|
| ニュートラルアクション | Neutral action |
| 振り向き（立ち） | Turn (standing) |
| 振り向き（しゃがみ） | Turn (crouching) |
| 立ち　→　しゃがみ | Stand → Crouch |
| しゃがみ状態 | Crouching |
| しゃがみ　→　立ち | Crouch → Stand |
| 前進 | Walk forward |
| 後退 | Walk back |
| ジャンプ予備動作 | Jump prep |
| 垂直ジャンプ（上昇） | Neutral jump (rising) |
| 前方ジャンプ（上昇） | Forward jump (rising) |
| 後方ジャンプ（上昇） | Back jump (rising) |
| 垂直ジャンプ（下降） | Neutral jump (falling) |
| 前方ジャンプ（下降） | Forward jump (falling) |
| 後方ジャンプ（下降） | Back jump (falling) |
| 垂直or後方小・中ジャンプ（上昇） | Neutral or back small/medium jump (rising) |
| 前方小・中ジャンプ（上昇） | Forward small/medium jump (rising) |
| 着地 | Landing |
| ダッシュ | Dash |
| バックステップ | Back step |
| ガード（立ち） | Guard (standing) |
| ガード（しゃがみ） | Guard (crouching) |
| ガード（空中） | Guard (air) |
