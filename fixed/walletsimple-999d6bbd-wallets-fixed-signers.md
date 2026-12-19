---
id: walletsimple-999d6bbd-wallets-fixed-signers
format: 2
title: Multisig wallet locks its funds if all three signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: A migrated signer still calls directly; funds lock only once all three signers have real code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37"
  name: "WalletSimple"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37#code
  proxy_of: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  copies: 137
  family: "0x42369ef63736a4e8a1d2a615bd8b54667e469388ce0f791c1e44ce8adcf44f54"
  upgradeable: "no"
  admin:
value:
  usd: 710330
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Have a signer move the wallet's funds to a wallet with changeable signers before all three signer accounts take real code.
evidence_level: source
checks:
- id: fixed-signers
  source: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  file: contracts/WalletSimple.sol
  line: 82
  has: "signers[allowedSigners[i]] = true;"
  says: init stores the three signers
  for: [what, justification]
- id: init-once
  source: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  file: contracts/WalletSimple.sol
  line: 145
  has: "require(!initialized, 'Contract already initialized');"
  says: init runs once; no other function writes the signers
  for: [what, justification, action]
- id: initialized
  call: "0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37"
  fn: initialized()(bool)
  is: "true"
  says: init has run here
  for: [justification]
- id: onlysigner
  source: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  file: contracts/WalletSimple.sol
  line: 137
  has: "require(isSigner(msg.sender), 'Non-signer in onlySigner method');"
  says: sendMultiSig requires the caller to be a signer
  for: [what, evidence-1, justification]
- id: ecdsa
  source: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  file: contracts/WalletSimple.sol
  line: 546
  has: "return ecrecover(operationHash, v, r, s);"
  says: the second signer is recovered with ecrecover
  for: [what, evidence-1]
- id: other-signer
  source: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  file: contracts/WalletSimple.sol
  line: 449
  has: "require(isSigner(otherSigner), 'Invalid signer');"
  says: the recovered address must be a signer
  for: [what, evidence-1]
- id: notself
  source: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  file: contracts/WalletSimple.sol
  line: 451
  has: "require(otherSigner != msg.sender, 'Signers cannot be equal');"
  says: the recovered signer must differ from the caller
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for: [what, evidence-1]
- id: signer-1
  call: "0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37"
  fn: isSigner(address)(bool)
  args: ["0x9c1234d89177e9975b0ab7b0827c1c96ef4631c9"]
  is: "true"
  says: signer 1 of three, set by init
  for: [notes]
- id: signer-1-code
  code: "0x9c1234d89177e9975b0ab7b0827c1c96ef4631c9"
  is: empty
  says: signer 1 has no code
  for: [notes]
- id: signer-2
  call: "0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37"
  fn: isSigner(address)(bool)
  args: ["0x84d8936c031d3fdc139c7f6cced22fe3ca3a4a64"]
  is: "true"
  says: signer 2 of three, set by init
  for: [notes]
- id: signer-2-code
  code: "0x84d8936c031d3fdc139c7f6cced22fe3ca3a4a64"
  is: empty
  says: signer 2 has no code
  for: [notes]
- id: signer-3
  call: "0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37"
  fn: isSigner(address)(bool)
  args: ["0x106c7e0b17498e6d6c4aeb40fc83ecb210e68c89"]
  is: "true"
  says: signer 3 of three, set by init
  for: [notes]
- id: signer-3-code
  code: "0x106c7e0b17498e6d6c4aeb40fc83ecb210e68c89"
  is: empty
  says: signer 3 has no code
  for: [notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37"]
  is: "503000000000000000000"
  says: the wallet holds 503 ETH
  for: [what]
- id: seq
  call: "0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37"
  fn: getNextSequenceId()(uint256)
  is: "1"
  says: no signed payout has run
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: payouts need a second signer's ecrecover against the init-fixed signer set; all three signers have no code and no setter exists."
  claims: "4f8470bf2e44c2326f07b8803ade3a59fa7ed8b50b254853a74df4a4d783ccea"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: payouts need a second signer's ecrecover against the init-fixed signer set; all three signers have no code and no setter exists."
  claims: "84a2770c54c85edda855203345e84bfb5ae7677587c071edbb08f47ed02eff54"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet holds 503 ETH and pays out when one of three fixed signers calls it and a second signer's ECDSA
signature approves. A signer whose account takes real code can still call, but not sign; an EIP-7702 delegation still
works. Funds lock once all three signers take real code.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0xe5dcdc13b628c2df813db1080367e929c1507ca0#code) requires the caller to be a signer and recovers a second,
  different signer with ecrecover.

## Reviewer notes

### Mechanism

The wallet is an EIP-1167 clone of WalletSimple `0xe5dcdc13`. sendMultiSig, sendMultiSigToken and sendMultiSigBatch
carry onlySigner (line 137): the caller must be one of the three signers that init stored once (lines
77-82, guarded at line 145). verifyMultiSig recovers a second address with ecrecover (line
546) and requires it to be a signer (line 449) and not the caller (line 451). Under EIP-8151 a signer
whose account has real code cannot be recovered, but it can still call while an unmigrated signer signs. Once all
three signers have real code no signature can be recovered, so no payout path remains.

### Checks

- Header facts at block 26,590,000; 137 addresses created in blocks 26,438,000 to 26,588,999 run this code (the post-snapshot rows of #465);
  this one holds the most.
- The three signers, from the init call at creation, are signers here and have no code; two have nonce 0 and the third 31.
- Ruled out: the same act by a direct call alone: every payout needs a recovered signature from another signer.
- Ruled out: an ERC-1271 path: the runtime has no isValidSignature selector.
- Ruled out: a replaceable signer set: only init writes the signers, and it has run.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source, as the reviewed card walletsimple-6e0fb142 (task #529).
