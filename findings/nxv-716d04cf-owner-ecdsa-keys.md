---
id: nxv-716d04cf-owner-ecdsa-keys
format: 2
title: Two forged ECDSA owner keys could move everything this NXV multisig holds
status: confirmed
severity: MEDIUM
justification: Two forged owner keys take all funds; the fix needs the owners to replace their ECDSA keys with post-quantum
  signers.
category: quantum-exposure
pattern: PQ-12
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x716d04cff2b7da3a87dab93de909f1b69c4dd58b'
  name: NXV
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x716d04cff2b7da3a87dab93de909f1b69c4dd58b#code
  proxy_of: '0x38e9e653ca941060d2454315eb260291746d0b58'
  copies: 1
  family: null
  upgradeable: null
  admin: null
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the funds to a wallet with post-quantum signers; NXV checks its owners by ECDSA only.
evidence_level: source
checks:
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x716d04cff2b7da3a87dab93de909f1b69c4dd58b'
  is: '2000000000000000'
  says: the wallet holds 0.002 ETH
  for:
  - evidence-2
- id: threshold
  call: '0x716d04cff2b7da3a87dab93de909f1b69c4dd58b'
  fn: getThreshold()(uint256)
  is: 2
  says: 2 owner signatures are needed
  for:
  - what
  - justification
- id: owners
  call: '0x716d04cff2b7da3a87dab93de909f1b69c4dd58b'
  fn: getOwners()(address[])
  is:
  - '0x05503ab97fe3fd1f7ef9200da89026cb4b347913'
  - '0x5d528f2334b7d336002dc169f0113a3c2b37447f'
  - '0xeb16a1f81306515387ccc911966b77d932fda85d'
  says: the wallet has three owners
  for:
  - what
  - evidence-2
- id: code-o1
  code: '0x05503ab97fe3fd1f7ef9200da89026cb4b347913'
  is: empty
  says: owner 1 has no code
  for:
  - what
  - evidence-2
- id: code-o2
  code: '0x5d528f2334b7d336002dc169f0113a3c2b37447f'
  is: empty
  says: owner 2 has no code
  for:
  - what
  - evidence-2
- id: code-o3
  code: '0xeb16a1f81306515387ccc911966b77d932fda85d'
  is: empty
  says: owner 3 has no code
  for:
  - what
  - evidence-2
- id: exec
  source: '0x38e9e653ca941060d2454315eb260291746d0b58'
  file: NXV.sol
  line: 124
  has: checkSignatures(txHash, "", signatures);
  says: execTransaction checks the owners' signatures
  for:
  - what
- id: ecdsa
  source: '0x38e9e653ca941060d2454315eb260291746d0b58'
  file: NXV.sol
  line: 175
  has: currentOwner = ecrecover(txHash, v, r, s);
  says: each signature is recovered by ECDSA
  for:
  - what
  - evidence-1
  - justification
  - action
- id: owner
  source: '0x38e9e653ca941060d2454315eb260291746d0b58'
  file: NXV.sol
  line: 177
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0)
  says: the recovered address must be an owner
  for:
  - what
  - evidence-1
- id: swap
  source: '0x38e9e653ca941060d2454315eb260291746d0b58'
  file: OwnerManager.sol
  line: 108
  has: owners[prevOwner] = newOwner;
  says: swapOwner replaces an owner
  for:
  - evidence-3
  - action
- id: self
  source: '0x38e9e653ca941060d2454315eb260291746d0b58'
  file: SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "Only be called from this contract");
  says: owner changes need a wallet transaction
  for:
  - evidence-3
- id: paid-1
  tx: "0xf5535b57aaa6b53561c67580f7cd6056f8d35fd29f0ff2e798cdb87e7d5adfbd"
  to: "0x716d04cff2b7da3a87dab93de909f1b69c4dd58b"
  ok: true
  says: "0x05503ab9, an owner, paid in 0.002 ETH"
  for: [whose, notes]
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures loops ecrecover and requires each recovered signer to be an owner (NXV.sol 175-177); the only 0x1626ba7e text is an unused interface constant."
  claims: "819474a09dd776da2b7f485bde225e00e0be1c1388249bb46d0b57897b0ceaaa"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NXV checks owners with ecrecover only (NXV.sol:175-177), 2 of 3 plain keys; I re-read the payers: the owner 0x05503ab9 deployed the wallet and sent its only 0.002 ETH, so operator holds."
  claims: "546205336c4bc81c97934c0f46443bc3466c4704f34ec2da361498abffa148d1"
related: []
---

## What happens

This NXV multisig moves funds when 2 of its 3 owners sign, and checks each signature by ECDSA only. All three owners are plain keys. Whoever derives two owner keys with a quantum computer can take all it holds.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x38e9e653ca941060d2454315eb260291746d0b58#code) recovers each owner with ecrecover and accepts it only if it is an owner; there is no contract-signature path.
- The [three owners](https://etherscan.io/address/0x716d04cff2b7da3a87dab93de909f1b69c4dd58b#readProxyContract) are accounts without code; the wallet holds 0.002 ETH.
- Owners change only by [swapOwner](https://etherscan.io/address/0x38e9e653ca941060d2454315eb260291746d0b58#code) in a wallet transaction.

## Reviewer notes

### Mechanism

XMultiSigProxy delegates every call to NXV 0x38e9e653ca941060d2454315eb260291746d0b58. execTransaction hashes the call and calls checkSignatures (NXV.sol 124), which loops threshold times: ecrecover(txHash, v, r, s) (175) must be an owner, in ascending order (177). Owner management (swapOwner, OwnerManager.sol 99-108) is authorized: only the wallet itself (SelfAuthorized.sol 10), in an owner-signed transaction. With no ERC-1271 path, an owner cannot become a post-quantum signer contract.

### Checks

- Header facts: this address alone, at block 26,590,000.
- Ruled out: a contract owner: all three owners have no code.
- Whose money: read from Etherscan's full lists up to block 26,590,000, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. Owner 0x05503ab9, which deployed the wallet, paid in all 0.002 ETH. So the money is read as the owners' own.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source and on-chain calls (task #557, row 91 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading; no question was open (task #849).
- 2026-12-31: whose users to operator, from the first reading of who paid in (#6921).
