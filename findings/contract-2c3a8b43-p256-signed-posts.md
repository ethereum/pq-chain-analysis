---
id: contract-2c3a8b43-p256-signed-posts
format: 2
title: Slot bridge posts are signed with P-256 keys a quantum attacker could forge
status: candidate
severity: LOW
justification: One forged signer key posts chosen hashes here; the contract holds 0 ETH and what reads the hashes is not shown
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2c3a8b4318914be0330cf3a2671f867e28ecf210#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: onchain
primitive: p256
checks:
- id: post-tx
  tx: "0x42026637a8ec2054398ba9971545842438e73e3474576349775db6c0d24ec2ae"
  to: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  ok: true
  says: a post (selector 0x1eabfd7c) succeeded at block 26,557,747
  for: [notes]
- id: p256-curve
  bytecode: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  has: 7f5ac635d8aa3a93e7b3ebbd55769886bc651d06b0cc53b0f63bce3c3e27d2604b
  says: the posting contract's own code carries the P-256 curve constant b
  for: [notes]
- id: p256-precompile
  bytecode: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  has: 6101005afa
  says: and calls the P-256 verification precompile at 0x100
  for: [notes]
- id: key0
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  data: "0xd0b1d5120000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d14d0181644307da6b81d7d6874d516b2c59c4400000000000000000000000000000000000000000000000000000000000000001e597e9f45c57006b1ddee367edf82be13f5d2b425c74ee07f1e7394484ed2e4e05eb9e090674072397cacf6dbebe6afd01d387d7d7887ffd2b00472d7c72e80c0c55f863366a1d3f18b5149f9296ea374d3e225d0a8299b846ef152e425bfd45941d71363314a783a97de104a1574aae13ea3982b717ed98fb90cd26d5b761dca2c11596b2f08643b00a406d3316080e9f2b292b515d802648e18e0f2f0c96c2c34d6965d2f80afda7f5c020eb8e25934524ecfa4d68f75d40af29f552a192bc25b608abc71f86f4d202ac885d6b09adad23af968d63d56e7116b4f51aae0a91"
  says: registered signer 0 is a record whose last two words are a 64-byte key (the post below is checked against them)
  for: [what, evidence-2]
- id: key1
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  data: "0xd0b1d5120000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000065000000000000000000000000cc96274c22aa25d25220affdf4119f953dd4d4100000000000000000000000000000000000000000000000000000000000000001961971275960585e891819d6cf9d6c65bcc1855f16dae1a86d2df4fc7904cc6a4bdaa8359bbdca824b90f32d86fd24811f7b37a902592602aedbf29e91587933f0ba72983f7ef84856c0bf509aafe8a3cca332385c286f8959dd3101822393ee5196ae0c83c390bb6518879f7fa507f13db3673ac620570e6143eb27b5ec2de9805fe96623cb36b1cc7ef800aa380078601fa28b0e11c2b02eae9ae2f24d8b294bbb715a938402ea1d529156f95b9e3353fdd346fe2040c36b6274998eda550da98876abb42d3ee7d8c5a44f5a7fb63de31edbe9bf0c012a0907e596ab91beb8"
  says: registered signer 1 is a record whose last two words are a 64-byte key
  for: [what, evidence-2]
- id: key2
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  data: "0xd0b1d5120000000000000000000000000000000000000000000000000000000000000002"
  is: "0x0000000000000000000000000000000000000000000000000000000000000066000000000000000000000000163e3384db1b792898dd2dba61f886d152c4614100000000000000000000000000000000000000000000000000000000000000014c948e5ad509ae90a343dca7a835ad2a36a0be76b5e3d6811579fcff0c86de9b9d1401a34745df1e0005365a78a18cc372915c76f62d12d8c7357632b8b4de6a0159fd161862a22f500fc26237c980f58009ff0c7e64c48a57574cca366da495b23153d09d5895376203538c4e9fb24e11314cf627ae9e749729a3c26c6c7f28d53ec50687404924cbec196801bb260a8fc7b6d3a583504ec7eea6ff9f75310a4b21876ee54cf71d3efd0531b9b97ac048dc21f944d44875c48dbf8482907ba4fd3a9f008fb5a7d4a26b34894434786d0fa48f34505ae364f26f9e82fd812a60"
  says: registered signer 2 is a record whose last two words are a 64-byte key
  for: [what, evidence-2]
- id: registered
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  fn: registered()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: three signers are registered at the block
  for: [what, evidence-2]
- id: eth-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x2c3a8b4318914be0330cf3a2671f867e28ecf210"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the contract's ETH balance is 0 at the block (token balances were not read)
  for: [what]
- id: slot-count
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  fn: slotCount()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: slotCount() reads 3 at the block
  for: [what, notes]
- id: posts-recent
  logs: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  topic: "0x1d3f156234c1b8070a7f52629dc1a6d0dd9b7b7d15657d21e16fbb4e497b7b55"
  from: 26588001
  to: 26590000
  count: 0
  says: no post event in the 2,000 blocks to the card's block
  for: [what, notes]
- id: posts-last
  logs: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  topic: "0x1d3f156234c1b8070a7f52629dc1a6d0dd9b7b7d15657d21e16fbb4e497b7b55"
  from: 26556000
  to: 26557999
  count: 12
  says: the 12 post events ran in blocks 26,557,743 to 26,557,748, about 32,000 blocks before the card's block
  for: [what, notes]
- id: key-slots
  storage: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  slot: "0xac33ff75c19e70fe83507db0d683fd3465c996598dc972688b7ace676c890780"
  is: "0xc34d6965d2f80afda7f5c020eb8e25934524ecfa4d68f75d40af29f552a192bc"
  says: the first of those two words (x) is the stored word the post reads
  for: [notes]
- id: post-control
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  data: "0x1eabfd7c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e082dd3a2cc274dd439fa4039bb4b4d530859f73fe75fc8fcc2b74fc47a4acc07f78b9511038bbe05a5ee469c96672e1d7d604d0d58301e7a6b56ca276c4de01510000000000000000000000000000000000000000000000000000000000000040a4741ea7230cd562c7254072795fc31f8a8a702f655a6fa6c6db5921f78611230b1ae7d667620fb485a95b6f07e7c2fee7e134a7aaf53a152655ebf5d4a9dd1f"
  from: "0x33b0f5beb282c565b24b908a9ebe4f3cfe3b024a"
  override: {"0x2c3a8b4318914be0330cf3a2671f867e28ecf210": {"stateDiff": {"0x1eacae5816005cb4c1758a3b57e6f5c0fccfbb5f64dfdbf29301fef7a7cdadf5": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}
  is: "0x"
  says: with the hash's posted marker cleared, the real post, one signature of signer 0, succeeds at the block
  for: [what, evidence-1]
- id: post-throwaway
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  data: "0x1eabfd7c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0d8ba08f7fd7a8a2e651a18783003919f081966292565425edeb9f6744feb39a27edf31bb1cf0baa76a7ea97b6125e7676d5269f2e3ffdae7750b470378995ce70000000000000000000000000000000000000000000000000000000000000040a4741ea7230cd562c7254072795fc31f8a8a702f655a6fa6c6db5921f78611230b1ae7d667620fb485a95b6f07e7c2fee7e134a7aaf53a152655ebf5d4a9dd1f"
  from: "0x33b0f5beb282c565b24b908a9ebe4f3cfe3b024a"
  override: {"0x2c3a8b4318914be0330cf3a2671f867e28ecf210": {"stateDiff": {"0x1eacae5816005cb4c1758a3b57e6f5c0fccfbb5f64dfdbf29301fef7a7cdadf5": "0x0000000000000000000000000000000000000000000000000000000000000000", "0xac33ff75c19e70fe83507db0d683fd3465c996598dc972688b7ace676c890780": "0x3d528b29e6fcd26f2685d818ef7c9e5fa9de9f6f15dec7d848b70d7e9595094d", "0xac33ff75c19e70fe83507db0d683fd3465c996598dc972688b7ace676c890781": "0x972a65caf4d2ea6cf05454bb8e8de3eccf718ebad012d721bc5e2c350f43a584"}}}
  is: "0x"
  says: with signer 0's key words replaced by a throwaway P-256 key, a post signed by that key (and no other signature) succeeds
  for: [what, evidence-1, notes]
- id: post-wrong-sig
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  data: "0x1eabfd7c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e082dd3a2cc274dd439fa4039bb4b4d530859f73fe75fc8fcc2b74fc47a4acc07f78b9511038bbe05a5ee469c96672e1d7d604d0d58301e7a6b56ca276c4de01510000000000000000000000000000000000000000000000000000000000000040a4741ea7230cd562c7254072795fc31f8a8a702f655a6fa6c6db5921f78611230b1ae7d667620fb485a95b6f07e7c2fee7e134a7aaf53a152655ebf5d4a9dd1f"
  from: "0x33b0f5beb282c565b24b908a9ebe4f3cfe3b024a"
  override: {"0x2c3a8b4318914be0330cf3a2671f867e28ecf210": {"stateDiff": {"0x1eacae5816005cb4c1758a3b57e6f5c0fccfbb5f64dfdbf29301fef7a7cdadf5": "0x0000000000000000000000000000000000000000000000000000000000000000", "0xac33ff75c19e70fe83507db0d683fd3465c996598dc972688b7ace676c890780": "0x3d528b29e6fcd26f2685d818ef7c9e5fa9de9f6f15dec7d848b70d7e9595094d", "0xac33ff75c19e70fe83507db0d683fd3465c996598dc972688b7ace676c890781": "0x972a65caf4d2ea6cf05454bb8e8de3eccf718ebad012d721bc5e2c350f43a584"}}}
  reverts_with: "0x5cd5d233"
  says: with the throwaway key stored, the real post's signature is refused (BadSignature)
  for: [what, evidence-1, notes]
- id: post-wrong-key
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  data: "0x1eabfd7c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0d8ba08f7fd7a8a2e651a18783003919f081966292565425edeb9f6744feb39a27edf31bb1cf0baa76a7ea97b6125e7676d5269f2e3ffdae7750b470378995ce70000000000000000000000000000000000000000000000000000000000000040a4741ea7230cd562c7254072795fc31f8a8a702f655a6fa6c6db5921f78611230b1ae7d667620fb485a95b6f07e7c2fee7e134a7aaf53a152655ebf5d4a9dd1f"
  from: "0x33b0f5beb282c565b24b908a9ebe4f3cfe3b024a"
  override: {"0x2c3a8b4318914be0330cf3a2671f867e28ecf210": {"stateDiff": {"0x1eacae5816005cb4c1758a3b57e6f5c0fccfbb5f64dfdbf29301fef7a7cdadf5": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}
  reverts_with: "0x5cd5d233"
  says: and the throwaway key's signature is refused against the real stored key
  for: [what, evidence-1, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: post-throwaway/post-wrong-sig/post-wrong-key show stored P-256 key words alone decide a post (PQ-9); eth-balance reads 0 ETH; slot-count, posts-recent and posts-last show open but idle"
  claims: "bdb3f59e1f66f93673f5d2e86c373558dace2f10c45fe40334581ca88b25489a"
related: []
---

## What happens

A slot-posting contract stores a hash when one registered signer's P-256 signature verifies. Forging one of three registered keys posts chosen hashes. It holds 0 ETH. The path is open but idle: no post in 2,000 blocks. What reads the hashes is not shown.

## Evidence

- A post is accepted for a signature by the P-256 key stored for the signer, and refused for any other ([the code](https://etherscan.io/address/0x2c3a8b4318914be0330cf3a2671f867e28ecf210#code)).
- Each of the three registered signers has a record whose last two words are a 64-byte key ([the account](https://etherscan.io/address/0x2c3a8b4318914be0330cf3a2671f867e28ecf210)).

## Reviewer notes

### Mechanism

Post (0x1eabfd7c) takes a signer index, three numbers, an r and an s, and a 64-byte payload. Traced on a local fork of block 26,557,746 (not a registry check): it hashes the domain string "smart-trade:ceremony:post:v1" with the chain, the contract, GENERATION, the numbers and the payload hash, takes sha256 of that, and verifies (r, s) against the key words stored for the signer (a call to 0x100, then an in-code P-256 routine). The trace shows no call to ecrecover (0x01) and none to VERIFIER. The differential in the checks shows only the stored key words decide: a throwaway key put in them passes, and the real signature then fails with BadSignature. One signature of one signer is enough for this path.

### Checks

- State of the post path: open but idle (post-throwaway accepts a fresh post at the block; slot-count 3; posts-recent 0 events in 2,000 blocks; posts-last 12 events around block 26,557,745). ETH balance 0 (eth-balance); tokens were not read, so nothing is claimed about them.

- Signer records come from slotAt(i): id, a 20-byte address, a flag, five words, then x and y. The post path reads only the x and y words (slots 5 and 6 of the signer's storage struct).
- eth_getCode at block 26,590,000: 7,263 bytes, no EIP-7702 designator, not a proxy; no verified source on Sourcify or Blockscout.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-12: casparschwa (task #2006): verifier found to check WebAuthn P-256; key type left open.
- 2026-12-12: #2128: the post path verifies P-256 signatures against stored (x, y) keys, shown by a throwaway-key differential; re-filed from PQ-17 (migration-notice) to PQ-9; the claims about a verifier that recovers are dropped.
- 2026-12-12: #2128: reviewer fix: 'holds no funds' now rests on an ETH balance check only, and the post path's state (open but idle) on slot-count and log checks.

### Questions

- What consumes the posted hashes (the other side named by HOME_CHAIN_ID), and does any value depend on them? Without it the impact and the rating stay open.
- Which function the ecrecover site (code offset 5677) serves: by a static walk only selector 0x7fca9141 reaches it; with zero arguments on a local fork it reverts SlotTaken for slot 0 and UnknownSlot for slots 3 and 4, so it acts on an existing slot. If it can replace a signer's key by an address's signature, that is a second card (PQ-17) and a path to a forged key. Its arguments are not decoded.
- Whether any function rewrites the key words is therefore open, and so is what the VERIFIER call (offset 7094, reached statically from post) serves.
