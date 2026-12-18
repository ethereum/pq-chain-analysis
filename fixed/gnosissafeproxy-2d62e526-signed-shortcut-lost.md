---
id: gnosissafeproxy-2d62e526-signed-shortcut-lost
format: 2
title: Safe owner's ECDSA signatures stop counting if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it can still approve on chain with approveHash.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2d62e5260d4ee1d0943db12dd253333865c27267"
  name: "GnosisSafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2d62e5260d4ee1d0943db12dd253333865c27267#code
  proxy_of: "0xe51abdf814f8854941b9fe8e3a4f65cab4e7a4a8"
  copies: 2
  family: "0xf4b625c76701938f75938880a926414b5f91471d32e21c0cbb37566b62495ca7"
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Approve transactions on chain with approveHash, or swap the owner out, before the owner's account takes real code.
evidence_level: source
checks:
- id: singleton
  storage: '0x2d62e5260d4ee1d0943db12dd253333865c27267'
  slot: '0x0'
  is: '0x000000000000000000000000e51abdf814f8854941b9fe8e3a4f65cab4e7a4a8'
  says: the Safe proxy runs the GnosisSafeL2 singleton 0xe51abdf8 from slot 0
  for:
  - proxy_of
  - what
- id: ecdsa
  source: '0xe51abdf814f8854941b9fe8e3a4f65cab4e7a4a8'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: the default branch recovers the owner from an ECDSA signature
  for:
  - what
  - evidence-1
- id: ownercheck
  source: '0xe51abdf814f8854941b9fe8e3a4f65cab4e7a4a8'
  file: contracts/GnosisSafe.sol
  line: 301
  has: owners[currentOwner] != address(0)
  says: each signer must be a stored owner
  for:
  - what
  - evidence-1
- id: approved
  source: '0xe51abdf814f8854941b9fe8e3a4f65cab4e7a4a8'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: an owner can approve by sending the transaction itself or by an on-chain approved hash
  for:
  - justification
  - action
  - evidence-1
- id: approvehash
  source: '0xe51abdf814f8854941b9fe8e3a4f65cab4e7a4a8'
  file: contracts/GnosisSafe.sol
  line: 333
  has: function approveHash(bytes32 hashToApprove) external {
  says: approveHash records that approval with no signature
  for:
  - justification
  - action
- id: owners
  call: '0x2d62e5260d4ee1d0943db12dd253333865c27267'
  fn: getOwners()(address[])
  is:
  - '0x5a527a2c09573500e1c9481fcbefbeb38ba5a945'
  says: the Safe has one owner
  for:
  - evidence-2
- id: threshold
  call: '0x2d62e5260d4ee1d0943db12dd253333865c27267'
  fn: getThreshold()(uint256)
  is: '1'
  says: and a threshold of one
  for:
  - evidence-2
- id: owner-code
  code: '0x5a527a2c09573500e1c9481fcbefbeb38ba5a945'
  is: delegation
  target: '0x69007702764179f14f51cdce752f4f775d74e139'
  says: the owner holds an EIP-7702 delegation, which still recovers under EIP-8151
  for:
  - evidence-2
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: checkNSignatures recovers each owner with ecrecover and its v==1 branch accepts the sender or an approved hash; one owner, threshold one, owner's delegation re-read at the block."
  claims: "570e96664dd4aaba947565ae75e95ef3e07fdd15664ac9c500406d7c4ecc5e57"
related: []
---

## What happens

This Safe runs transactions signed by its owner, recovered with ECDSA. If the owner's account takes real code, its
signatures stop counting; the owner can still approve each transaction on chain or send it itself. An EIP-7702
delegation keeps working.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xe51abdf814f8854941b9fe8e3a4f65cab4e7a4a8#code) recovers each owner with ecrecover, and also accepts an owner that sent the transaction or approved its hash on chain.
- [The Safe](https://etherscan.io/address/0x2d62e5260d4ee1d0943db12dd253333865c27267#readContract) has one owner and a threshold of one; the owner's account holds an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The address is a Safe proxy whose slot 0 names the GnosisSafeL2 singleton 0xe51abdf8. checkNSignatures recovers
each signature with ecrecover (lines 295, 299) and requires a stored owner (line 301); its v == 1 branch instead
accepts an owner that is the sender or that called approveHash (lines 291, 333). Under EIP-8151 an owner whose
account has real code is not recovered, so it loses only the signed route; approveHash and sending the transaction
itself still work, and the owners can swap it out with swapOwner.

### Checks

- eth_getCode at block 26,590,000: 124 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x2d62e5260d4ee1d0943db12dd253333865c27267: verified, name GnosisSafeProxy
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: one owner 0x5a52...a945 (EIP-7702 delegation to 0x69007702, nonce 202), threshold 1, Safe nonce 1, no modules; it holds nothing priced.
- Copies: 0xa571513bda751f2ce043967de20a1e0f2c102670 runs the same singleton (row 103): one owner 0x468c...ac8b, no code, threshold 1, Safe nonce 2, no modules, nothing priced.
- Ruled out: the row's fixed-signer issue: the owners are stored and changeable by the Safe itself (swapOwner, addOwnerWithThreshold).
- The singleton's code hash differs from the GnosisSafeL2 0x3e5c6364 cards, so this is not a copy of them.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified singleton (task #558, rows 102 and 103).
