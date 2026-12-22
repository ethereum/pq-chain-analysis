---
id: contract-8c57f6d5-rotate-signer-before-migrating
format: 2
title: DeBots reveals stop if the authorization signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  code: bytecode
  code_url: https://etherscan.io/address/0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff#code
  proxy_of: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the authorization signer with setAuthorizationSigner before moving that signer's account to real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  has: 606082015282805260015afa15610962575f516001600160a01b03811615
  says: the code calls the ecrecover precompile (address 1) with all remaining gas and reads the recovered address
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  has: 5b6076546001600160a01b03918216911614
  says: the recovered address is compared with the stored signer in slot 0x76
  for:
  - evidence-1
  - justification
  - what
- id: reject
  bytecode: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  has: 5b90615829565b506004811015610b13571590811591610af9575b506109ab57
  says: after the recovery, an error or a mismatch with the stored signer jumps to the revert at 0x9ab
  for:
  - evidence-1
  - what
- id: reject-err
  bytecode: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  has: 5b637c75aa6f60e11b5f5260045ffd
  says: the code at 0x9ab reverts with error 0xf8eb54de, NotEligible()
  for:
  - notes
- id: no-1271
  bytecode: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: signer-getter
  call: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  fn: authorizationSigner()(address)
  is: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  says: the authorization signer at the block
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  slot: '0x76'
  is: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  says: slot 0x76, which the recovery is compared with, holds the authorization signer
  for:
  - notes
- id: signer-code
  code: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer is an account with an EIP-7702 delegation, which still recovers under the change
  for:
  - what
- id: setter
  bytecode: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  has: 612f9c613cc6565b6001600160a01b03168015610903576020817f0a532b9937533958045e7937301d715f700dc105a092b674a1301146b140342e926001600160601b0360a01b6076541617607655
  says: the setter runs the owner check at 0x3cc6, rejects the zero address and writes the new signer into slot
    0x76
  for:
  - action
  - evidence-2
  - justification
- id: setter-sel
  selector: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  fn: setAuthorizationSigner(address)
  says: the code has the setAuthorizationSigner(address) entry
  for:
  - action
  - evidence-2
- id: onlyowner
  bytecode: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  has: 5b5f80516020615992833981519152546001600160a01b03163303613ce657
  says: the check at 0x3cc6 lets only the address in the owner slot through
  for:
  - action
  - evidence-2
  - justification
- id: owner-slot
  bytecode: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  has: 9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300
  says: the owner slot the check reads is the ERC-7201 Ownable slot
  for:
  - notes
- id: owner
  call: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  fn: owner()(address)
  is: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  min: 828
  says: the owner account has sent transactions, so its key is live
  for:
  - justification
- id: domain
  call: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000008c57f6d52c7de20aaf35d383451c8d6e67b639ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000b4465426f7452657665616c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: eip712Domain() names the signing domain DeBotReveal, version 1, on this address
  for:
  - what
- id: nft-slot
  storage: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  slot: '0x33'
  is: '0x8d80efb61341e4b8459fbb52b213d5c25a1af179'
  says: slot 0x33 holds the NFT contract whose ownerOf the reveal asks
  for:
  - what
- id: nft-name
  call: '0x8d80efb61341e4b8459fbb52b213d5c25a1af179'
  fn: name()(string)
  is: DeBots
  says: that NFT contract is DeBots
  for:
  - what
- id: ownerof
  bytecode: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  has: 6033546040516331a9108f60e11b81526004810184905290602090829060249082906001600160a01b03165afa908115610962575f91610ab5575b506001600160a01b03163314
  says: after the signature check, the reveal calls ownerOf (0x6352211e) on the NFT in slot 0x33 and compares the
    owner with the caller
  for:
  - what
- id: mode
  storage: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  slot: '0x3a'
  is: 2
  says: the mode that gates reveals is 2, not 0, at the block
  for:
  - notes
- id: upgrade-sel
  selector: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation has the UUPS upgrade entry
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  is: 0
  says: the address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-8c57f6d5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DeBots reveal proxy (unverified implementation): both reveal entries (0xa71f14c1, 0x8e32ed2c)
    recover with ECDSA (all gas) and compare only with the signer in slot 0x76, no ERC-1271 and no unsigned reveal;
    reveal open (mode 2, 805 of 3,500). Signer 0x94d8...54c7 and owner 0xfe93...b1be are EIP-7702-delegated accounts;
    setAuthorizationSigner is owner-only and the owner is live (828 transactions). Re-rated LOW to INFORMATIONAL,
    PQ-17; candidate on bytecode; whose empty. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both reveal entries compare recovery with slot 0x76 signer, no 1271; owner-only setAuthorizationSigner, owner live; reveal open (mode 2, 805 of 3,500)"
  claims: "ec178f930a6105d1b0a743e6cb456f492b2dc91f7218a4111b76805dd1058ab0"
related: []
---

## What happens

This contract handles reveals for DeBots NFT holders and accepts one only with an ECDSA signature from its stored authorization signer. If that signer's account takes real code, reveals revert; an EIP-7702 delegation, which the signer has today, keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x1f9a27fc9ea14b4430750e3b718b92752573929a#code) recovers the signature with ECDSA, compares it with the stored signer and reverts on a mismatch, with no ERC-1271 check.
- The [owner](https://etherscan.io/address/0xfe93d561a66c7f71862219bbd640bddb9f7eb1be) can replace the [signer](https://etherscan.io/address/0x94d84a02448856005124c678dd435fe3b87f54c7) with setAuthorizationSigner.

## Reviewer notes

### Mechanism

The proxy runs the unverified implementation 0x1f9a27fc. Both reveal entries (selector 0xa71f14c1, called by the holder, and 0x8e32ed2c, callable only by the router stored in slot 0x79) require mode (slot 0x3a) to be non-zero and slot 0x72 not to equal 3,500, check a deadline, build an EIP-712 digest in the DeBotReveal domain and call a shared helper that recovers it with the ecrecover precompile, forwarding all gas. The recovered address is compared with slot 0x76 (authorizationSigner()); an error or a mismatch reverts with NotEligible (0xf8eb54de). The holder path then checks ownerOf on the DeBots NFT stored in slot 0x33 against the caller. setAuthorizationSigner (0x45fe486c) first runs the Ownable check against the ERC-7201 owner slot 0x9016d0...9300, rejects the zero address and writes slot 0x76. At block 26,438,999 mode is 2, the signer 0x94d8...54c7 holds an EIP-7702 delegation to 0x63c0...e32b (nonce 1,805) and the owner 0xfe93...b1be holds an EIP-7702 delegation (nonce 828).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a fixed gas amount to the precompile: the recovery passes GAS to the STATICCALL, so it forwards all gas.
- Ruled out: a reveal without the signature: both reveal entries jump to the same recovery and revert on an error or a mismatch; the owner functions found (setAuthorizationSigner, a mode setter, a router setter, upgradeToAndCall, ownership transfer) do not reveal.
- Ruled out: a dead key: the signer and the owner are accounts with EIP-7702 delegations and nonces 1,805 and 828 at the block.
- Ruled out: transactions that fail at their sender's gas limit under the change belong to this address's separate sender-gas-limits row, not to this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
