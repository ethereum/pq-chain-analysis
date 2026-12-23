---
id: contract-eb909624-rotate-signer-before-migrating
format: 2
title: Relayer keys of this escrow must be rotated before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a relayer moves to real code; the governor can then replace that relayer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  code: bytecode
  code_url: https://etherscan.io/address/0xeb909624bba64e7932cbac2af5482c3d45ad8869#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace a relayer key with setRelayer before moving that relayer's account to real code.
evidence_level: bytecode
checks:
- id: sel-release
  bytecode: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  has: 6344c6a476146103f4
  says: the dispatcher routes selector 0x44c6a476, the relayer-signed release, into the code that runs the relayer
    check
  for:
  - evidence-1
  - what
- id: relayer-check
  bytecode: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  has: 612393565b91509150801580610a4257506001600160a01b0382165f9081526008602052604090205460ff16155b15610a6057604051638baa579f
  says: after the ecrecover routine, the code reverts with InvalidSignature unless the recovered address is set
    in the relayer mapping at slot 8
  for:
  - evidence-1
  - justification
  - what
- id: set-relayer
  bytecode: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  has: 5b5f80516020613f6a8339815191526120c28161216c565b6001600160a01b0383166120e95760405163d92e233d60e01b815260040160405180910390fd5b6001600160a01b0383165f81815260086020908152604091829020805460ff19168615159081179091559151918252
  says: setRelayer checks the role stored at code offset 0x3f6a, refuses the zero address and writes the relayer
    mapping at slot 8
  for:
  - action
  - evidence-2
  - justification
- id: sel-setrelayer
  selector: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  fn: setRelayer(address,bool)
  says: setRelayer is in the runtime code
  for:
  - action
  - evidence-2
- id: gov-const
  bytecode: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  has: 7935bd0ae54bc31f548c14dba4d37c5c64b3f8ca900cb468fb8abd54d5894f55
  says: the governor role constant setRelayer checks is in the code
  for:
  - notes
- id: gov-role
  call: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7935bd0ae54bc31f548c14dba4d37c5c64b3f8ca900cb468fb8abd54d5894f55'
  - '0x0088cdc66ec5e46d289aa38499ffb3e78076de4a'
  is: 'true'
  says: 0x0088cdc6 holds the governor role
  for:
  - action
  - evidence-2
  - justification
- id: gov-name
  call: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  fn: GOVERNOR_ROLE()(bytes32)
  is: '0x7935bd0ae54bc31f548c14dba4d37c5c64b3f8ca900cb468fb8abd54d5894f55'
  says: that constant is GOVERNOR_ROLE
  for:
  - notes
- id: gov-code
  code: '0x0088cdc66ec5e46d289aa38499ffb3e78076de4a'
  is: empty
  says: the governor is an account without code
  for:
  - evidence-2
  - justification
- id: gov-nonce
  nonce: '0x0088cdc66ec5e46d289aa38499ffb3e78076de4a'
  min: 1
  says: the governor has sent transactions
  for:
  - evidence-2
  - justification
- id: refund
  bytecode: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  has: 33146118c857604051633cc50b4560e01b815260040160405180910390fd5b61038481602001516118da9190613dbb565b4210156118fa
  says: the refund path requires the caller to be the lock's depositor and the time past the stored time plus 900
    seconds
  for:
  - what
- id: refund-window
  call: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  fn: REFUND_WINDOW()(uint256)
  is: '900'
  says: the refund window is 900 seconds
  for:
  - what
- id: sigcheck-codefirst
  bytecode: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  has: 5b5f836001600160a01b03163b5f03613238575f806131f8858561348b56
  says: the deal signature check reads the signer's code size first and branches to ERC-1271 when it has code
  for:
  - notes
- id: erc1271
  bytecode: '0xeb909624bba64e7932cbac2af5482c3d45ad8869'
  has: 5b805160408051630b135d3f60e11b
  says: the ERC-1271 branch calls isValidSignature (0x1626ba7e) with the full signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb909624, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified escrow: a lock is released when a key on the relayer list (slot 8) signs with plain
    ECDSA, no ERC-1271 path; the governor, a live account, can change the list with setRelayer, and depositors reclaim
    their own lock after 900 seconds. The signed-deal path asks ERC-1271 with the full signature (#1030) and is
    not cited. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter agreed. Candidate
    on bytecode evidence; whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b7d7129c251fa680e2b7b86ef4adbac3eb10afbc2e64408362123a7f19cd3c04"
related: []
---

## What happens

This escrow releases a lock when a key on its relayer list signs the release with ECDSA. A relayer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Depositors can still reclaim their own lock after a 900-second refund window.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xeb909624bba64e7932cbac2af5482c3d45ad8869#code) recovers the release signature and reverts unless the signer is on the relayer list.
- [setRelayer](https://etherscan.io/address/0xeb909624bba64e7932cbac2af5482c3d45ad8869#code) changes the relayer list and needs the governor role, held at this block by an account without code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly and a decompiler's output. Selector 0x44c6a476 checks a deadline and that the lock's state (mapping at slot 15) is 1, recovers a 65-byte signature over an EIP-712 hash with a plain ecrecover routine (offset 0x2393, all gas forwarded), and reverts with InvalidSignature unless the recovered address is non-zero and set in the relayer mapping at slot 8 (offsets 0x0a15-0x0a4f; isRelayer reads the same slot). It then marks the lock and sends its assets to the recipient argument. setRelayer(address,bool) (offset 0x20ab) checks GOVERNOR_ROLE (the constant at code offset 0x3f6a), refuses the zero address and writes slot 8. GOVERNOR_ROLE and DEFAULT_ADMIN_ROLE are held by 0x0088cdc66ec5e46d289aa38499ffb3e78076de4a, an account without code with nonce 196. The refund path (offset 0x18aa) requires the caller to be the lock's stored depositor and the time to be past the stored time plus 900 seconds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the signed deal (selector 0xc793faa3, the only recoveries traced): it uses a signature check that reads the signer's code size first and asks a signer with code through ERC-1271 isValidSignature with the full signature (offsets 0x31da and 0x34d4), so a deal signer moving to real code is still asked; not affected by the owner's ruling.
- Ruled out: the replays of the deal transaction: the EIP-8151 run alone succeeds; the runs with code or a delegation at the deal signer revert because any signer with code is asked through ERC-1271, which the placed code does not answer; this is today's behaviour, not the change, so they are not cited.
- Ruled out: a fixed gas amount: both recovery routines pass all remaining gas (GAS before STATICCALL at offsets 0x23f7 and 0x35b3).
- Ruled out: the tool reads no ETH or priced tokens at this address; unpriced tokens held were not read, so the card makes no claim about holdings.

### Questions

- Which addresses are on the relayer list at block 26,438,999? The relayer-change events of this address (topic 0x4b36b2e66f38ed349bec532105790177f1283bcbc094e6cd48565195d3033c43) list them; the deal transaction's sender, its signer and the governor are not relayers.
- Does anyone besides 0x0088cdc66ec5e46d289aa38499ffb3e78076de4a hold GOVERNOR_ROLE? RoleGranted logs of this address show it.
- Whose assets sit in open locks at the block, if any? The lock events show it; the card leaves whose empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
