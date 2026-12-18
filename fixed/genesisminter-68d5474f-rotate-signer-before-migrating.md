---
id: genesisminter-68d5474f-rotate-signer-before-migrating
format: 2
title: License sale's whitelisting stops if its code signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the code signer's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  name: "GenesisMinter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x68d5474feba4ce6511e69c5c34142adb1002271a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xae96f62f86f2705d83d86fa7f186d4d2434408be"
value:
  usd: 68915
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh code signer with setCodeSigner before the current signer key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  file: src/sale/GenesisMinter.sol
  lines: [113, 115]
  has: "if (error != ECDSA.RecoverError.NoError || signer != codeSigner) {"
  says: whitelist recovers the code signer's signature with ECDSA and requires the stored codeSigner
  for: [what, evidence-1, notes]
- id: whitelist-foreign
  call: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  data: "0xdef37408000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8baa579f"
  says: a whitelisting signed by anyone else is refused (InvalidSignature)
  for: [what, evidence-1]
- id: mint-needs-whitelist
  call: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  data: "0xa0712d680000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x584a7938"
  says: a wallet that is not whitelisted cannot buy (NotWhitelisted)
  for: [what, notes]
- id: set-signer
  source: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  file: src/sale/GenesisMinter.sol
  line: 89
  has: "function setCodeSigner(address signer) external onlyOwner {"
  says: the owner sets the code signer
  for: [justification, action, notes]
- id: set-signer-owner
  call: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  data: "0xae5e424f000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xae96f62f86f2705d83d86fa7f186d4d2434408be"
  is: "0x"
  says: the owner's call is accepted
  for: [evidence-2]
- id: signer
  call: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  fn: codeSigner()(address)
  is: "0x21b4a0a5e46e331ba4162c753374614bc3fc1c5c"
  says: the code signer is 0x21b4...1c5c
  for: [evidence-2]
- id: signer-code
  code: "0x21b4a0a5e46e331ba4162c753374614bc3fc1c5c"
  is: empty
  says: the code signer is a plain key
  for: [justification]
- id: sale-end
  call: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  fn: saleEnd()(uint256)
  is: "1803081600"
  says: the sale runs until 2027-02-20
  for: [evidence-2]
- id: not-launched
  call: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  fn: launched()(bool)
  is: false
  says: and has not launched
  for: [evidence-2]
- id: owner
  call: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  fn: owner()(address)
  is: "0xae96f62f86f2705d83d86fa7f186d4d2434408be"
  says: the owner is 0xae96...08be
  for: [evidence-2]
- id: owner-threshold
  call: "0xae96f62f86f2705d83d86fa7f186d4d2434408be"
  fn: getThreshold()(uint256)
  is: "3"
  says: a Safe with a threshold of 3
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: launch-owner
  source: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  file: src/sale/GenesisMinter.sol
  line: 187
  has: "function launch(IGenesisBank bank) external onlyOwner {"
  says: launch, which moves the raised ETH on, is the owner's and takes no signature
  for: [notes]
- id: withdraw-owner
  source: "0x68d5474feba4ce6511e69c5c34142adb1002271a"
  file: src/sale/GenesisMinter.sol
  line: 227
  has: "function withdrawTeamShare() external onlyOwner {"
  says: withdrawTeamShare is the owner's and takes no signature
  for: [notes]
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelist requires tryRecover == codeSigner (113-115); mint needs a whitelist; setCodeSigner is the owner Safe's (89), accepted on chain; ETH leaves by owner-only calls."
  claims: "373f9ba2570ad12b6cf86e04117c9a477e91cf0cbc9bdef9893437a07f381cf6"
related: []
---

## What happens

This genesis License sale lets a wallet buy only after it is whitelisted with a signature from the code signer key,
recovered with ECDSA. If that key's account takes real code, new whitelistings stop until the owner sets another
signer with setCodeSigner; wallets already whitelisted keep buying.

## Evidence

- [whitelist](https://etherscan.io/address/0x68d5474feba4ce6511e69c5c34142adb1002271a#code) recovers the code signer's signature with ECDSA and refuses any
  other signer; mint needs a whitelisted wallet.
- [The sale](https://etherscan.io/address/0x68d5474feba4ce6511e69c5c34142adb1002271a#readContract) runs until 2027-02-20 and names its code signer, a plain
  key, and its owner, a Safe that can replace it.

## Reviewer notes

### Mechanism

whitelist (lines 98-121) recovers an EIP-712 authorization binding the wallet, its code and its sponsor with
OpenZeppelin's ECDSA.tryRecover and requires the stored codeSigner (lines 113-117); mint (lines 126-158) needs a
whitelisted wallet. setCodeSigner (line 89) is the owner's. Under EIP-8151 a signer whose account has real code is not
recovered, so new whitelistings stop. The raised ETH leaves through launch and withdrawTeamShare, both the owner's, and
needs no signature.

### Checks

- Header facts at block 26,590,000; row 299 of the post-snapshot rows (#465, task #534), family `0x1c645d13`.
- The code signer has nonce 0; the owner is a 3-of-n Safe. 61 Licenses were sold; the contract holds 48.8 ETH.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #534).
