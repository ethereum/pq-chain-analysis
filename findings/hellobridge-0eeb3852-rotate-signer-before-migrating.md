---
id: hellobridge-0eeb3852-rotate-signer-before-migrating
format: 2
title: Bridge withdraw signers must be replaced before they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Not set up at the block; once set, a signer with real code blocks withdraw until the owner replaces
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  name: HelloBridge
  code: verified
  code_url: https://etherscan.io/address/0x0eeb3852f67e6391454df07c7ebda9b30da444e3#code
  copies: 3
  family: 1a318bf53d2ce81b01b280c62cf147aa
  upgradeable: 'no'
  admin: '0xd2d63724c69cd40d16ef6503a00a79702b3e2df0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a withdraw signer with the owner's signer setter before that signer's account takes real code.
evidence_level: source
checks:
- id: sig1
  storage: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  slot: 1
  is: '0x0'
  says: the first withdraw signer slot is unset
  for:
  - evidence-2
  - justification
  - what
- id: sig2
  storage: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  slot: 2
  is: '0x0'
  says: the second withdraw signer slot is unset
  for:
  - evidence-2
  - justification
  - what
- id: store
  storage: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  slot: 3
  is: '0x0'
  says: the store address that withdraw calls is unset
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  is: 0
  says: the address holds no ETH
  for:
  - what
- id: owner
  storage: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  slot: 0
  is: '0xd2d63724c69cd40d16ef6503a00a79702b3e2df0'
  says: the owner is 0xd2d6...2df0
  for:
  - action
- id: owner-live
  nonce: '0xd2d63724c69cd40d16ef6503a00a79702b3e2df0'
  is: 106
  says: the owner has sent 106 transactions and is live
  for:
  - action
  - what
- id: ecrec
  bytecode: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - justification
  - what
- id: cmp1
  bytecode: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  has: 6001549093906112e6906001600160a01b031661
  says: withdraw loads the first signer from slot 1 to compare with the recovered address
  for:
  - justification
  - what
- id: cmp2
  bytecode: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  has: 5b600254829061131c906001600160
  says: withdraw loads the second signer from slot 2 to compare with the second recovered address
  for:
  - justification
  - what
- id: w1
  bytecode: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  has: '6001541617600155'
  says: a setter overwrites the first signer in slot 1
  for:
  - action
- id: w2
  bytecode: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  has: '6002541617600255'
  says: a setter overwrites the second signer in slot 2
  for:
  - action
- id: set1-owner
  call: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  data: '0x7ccbfe7c0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  from: '0xd2d63724c69cd40d16ef6503a00a79702b3e2df0'
  is: 0x
  says: the owner can set the first withdraw signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set1-other
  call: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  data: '0x7ccbfe7c0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: any other caller is refused by the owner check
  for:
  - action
  - evidence-2
- id: set2-owner
  call: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  data: '0xa717640b0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  from: '0xd2d63724c69cd40d16ef6503a00a79702b3e2df0'
  is: 0x
  says: the owner can set the second withdraw signer
  for:
  - action
  - justification
  - what
- id: set2-other
  call: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  data: '0xa717640b0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: any other caller is refused by the owner check
  for:
  - action
- id: set3-owner
  call: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  data: '0x1a82bd590000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  from: '0xd2d63724c69cd40d16ef6503a00a79702b3e2df0'
  is: 0x
  says: the owner can set the store address
  for:
  - what
- id: set3-other
  call: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  data: '0x1a82bd590000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: any other caller is refused by the owner check
  for:
  - notes
- id: src-name
  source: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  file: contracts/HelloBridge.sol
  line: 34
  has: contract HelloBridge is Ownable(msg.sender)
  says: the verified contract is HelloBridge
  for:
  - name
- id: src-recover
  source: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  file: contracts/HelloBridge.sol
  line: 221
  has: address signer = ecrecover(hash, v, r, s);
  says: recoverSigner recovers with ecrecover
  for:
  - evidence-1
  - what
- id: src-cmp
  source: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  file: contracts/HelloBridge.sol
  lines:
  - 338
  - 343
  has: if (recoverSigner(ethSignedHash, signature2) != withdrawSigner2) {
  says: claimFromChain requires each signature to recover to its stored withdraw signer
  for:
  - evidence-1
  - what
- id: src-set
  source: '0x0eeb3852f67e6391454df07c7ebda9b30da444e3'
  file: contracts/HelloBridge.sol
  lines:
  - 416
  - 428
  has: withdrawSigner2 = _withdrawSigner2;
  says: the owner replaces either withdraw signer with setWithdrawSigner and setWithdrawSigner2
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0eeb3852-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HelloBridge, not set up at the block; a live owner can set the two withdraw signers, so INFORMATIONAL
    PQ-17. First author proposed removal; the refuter showed the live owner reopens it (rule 7), a fresh author
    wrote the notice and the second refuter agreed. Reader corrections: the code is verified on Sourcify or Blockscout,
    so evidence moved to source lines (recoverSigner 221, claimFromChain 338-343, setters 416-428), evidence_level
    source and name HelloBridge with its source check. Copy in use 0x7823…68af added as its own row.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimFromChain requires ecrecover to match withdrawSigner1/2 (HelloBridge.sol:221,338-343); both unset at the block; live owner sets them (416-428, set1-owner)"
  claims: "a565b4ee296ae428f5ed2589850e7266ef695614aaac16580c5f197408e8be4f"
related: []
---

## What happens

This bridge is not set up at the block: both withdraw signers and its store address are unset, and it holds no ETH. Once its live owner sets them, withdraw needs an ECDSA signature from each stored signer, so a signer whose account takes real code blocks it.

## Evidence

- [claimFromChain](https://etherscan.io/address/0x0eeb3852f67e6391454df07c7ebda9b30da444e3#code) requires two signatures recovered with ecrecover to match the two stored withdraw signers.
- The owner replaces each signer with [setWithdrawSigner and setWithdrawSigner2](https://etherscan.io/address/0x0eeb3852f67e6391454df07c7ebda9b30da444e3#code); both are unset at the block.

## Reviewer notes

### Mechanism

Verified source, HelloBridge.sol. claimFromChain (selector 0xebc6ff9d, four arguments: two numbers and two signatures) checks a pause flag in slot 5, calls the store address in slot 3, hashes the caller, the arguments, the chain id and this address, recovers the first signature with the ecrecover precompile (PUSH1 1, GAS, STATICCALL at 0x1630) and reverts unless it equals the address in slot 1 (0x12cf-0x12f3), then does the same for the second signature against slot 2 (0x1305-0x1320), then calls the store (0x97b6cb91) and transfers a token to the caller. There is no ERC-1271 or code-size branch for the signers; the only EXTCODESIZE on this path is on the store. The setters 0x7ccbfe7c and 0xa717640b overwrite slots 1 and 2 (SSTORE at 0x0e3a and 0x0f76) and 0x1a82bd59 sets slot 3; each is guarded by the Ownable check (OwnableUnauthorizedAccount 0x118cdaa7 for any other caller). At the block only the constructor state is set: owner in slot 0, 0xdead in slot 7, 200 in slot 8.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: path-closed: the signers and store are unset, but the owner 0xd2d6...2df0 (106 transactions sent) can set them: eth_call of each setter from the owner succeeds and from another caller reverts.
- Ruled out: erc1271: no ERC-1271 call or code-size check on the signers in withdraw; the recovered address is compared with slots 1 and 2 directly.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas (GAS before STATICCALL), so no fixed gas amount fails under the change alone.
- Ruled out: copies: the same code runs at 0x7823758064403089f2500e10b58ad75536b868af, whose signers are set and whose withdraw was replayed; that copy is its own row and its replay is not cited here.
- Ruled out: use: the dossier shows no calls to this address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
