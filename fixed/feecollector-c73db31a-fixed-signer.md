---
id: feecollector-c73db31a-fixed-signer
format: 2
title: Fee collector stops approving signed orders if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner is fixed in the code, so only a new
  deployment fixes it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc73db31a51aa0b9bf04efd210faadd1f92a2e24f'
  name: FeeCollector
  code: verified
  code_url: https://etherscan.io/address/0xc73db31a51aa0b9bf04efd210faadd1f92a2e24f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a new collector with an owner that can still sign before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc73db31a51aa0b9bf04efd210faadd1f92a2e24f'
  file: contracts/FeeCollector.sol
  lines:
  - 26
  - 32
  has: signer = ECDSA.recover(keccak256(abi.encodePacked(hash, address(this))), signature);
  says: isValidSignature recovers the signer with ECDSA on both branches
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc73db31a51aa0b9bf04efd210faadd1f92a2e24f'
  file: contracts/FeeCollector.sol
  line: 34
  has: if (signer == _OWNER) magicValue = this.isValidSignature.selector;
  says: the ERC-1271 magic value is returned only when the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xc73db31a51aa0b9bf04efd210faadd1f92a2e24f'
  file: contracts/FeeCollector.sol
  line: 11
  has: address private immutable _OWNER;
  says: the owner is an immutable set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noupgrade
  selector: '0xc73db31a51aa0b9bf04efd210faadd1f92a2e24f'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - action
  - justification
- id: ownerbytes
  bytecode: '0xc73db31a51aa0b9bf04efd210faadd1f92a2e24f'
  has: a98f85f55f259ef41548251c93409f1d60e804e4
  says: the deployed code holds the owner address as its immutable
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0xa98f85f55f259ef41548251c93409f1d60e804e4'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xa98f85f55f259ef41548251c93409f1d60e804e4'
  min: 12906
  says: the owner key has sent at least 12,906 transactions, so it is live
  for:
  - evidence-2
- id: onlyowner
  source: '0xc73db31a51aa0b9bf04efd210faadd1f92a2e24f'
  file: contracts/FeeCollector.sol
  line: 22
  has: if(msg.sender != _OWNER) revert OnlyOwner();
  says: the owner functions check only the direct caller
  for:
  - what
  - whose
- id: rescue
  source: '0xc73db31a51aa0b9bf04efd210faadd1f92a2e24f'
  file: contracts/BalanceManager.sol
  lines:
  - 162
  - 164
  has: function transfer(IERC20 token, address to, uint256 amount) external onlyOwner {
  says: only the owner moves tokens out of the collector
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc73db31a51aa0b9bf04efd210faadd1f92a2e24f'
  is: '0'
  says: the collector holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-c73db31a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17, INFORMATIONAL): the owner is an immutable and nothing upgrades the
    collector; refuter agreed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: isValidSignature (FeeCollector.sol:26-34) answers magic only when ECDSA.recover equals immutable _OWNER; no upgrade path, owner a live code-less EOA \u2014 PQ-17 migration-notice holds"
  claims: "0718a347c21bb834b062ca196314593ac172c863e7780f0883fdfa50569a9990"
related: []
---

## What happens

This fee collector approves signatures made for it (ERC-1271) only when ECDSA recovers its owner, an address fixed at deployment. If the owner's account takes real code, nothing it signs is approved; an EIP-7702 delegation keeps working, and the owner still calls its other functions directly.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xc73db31a51aa0b9bf04efd210faadd1f92a2e24f#code) recovers the signer with ECDSA and answers yes only when it equals the immutable owner.
- The [owner](https://etherscan.io/address/0xa98f85f55f259ef41548251c93409f1d60e804e4) is an account without code that has sent at least 12,906 transactions.

## Reviewer notes

### Mechanism

isValidSignature (FeeCollector.sol, lines 26-35) recovers the signer with the 1inch ECDSA library (raw hash when the caller is the limit order protocol set at deployment, else the hash bound to this address) and returns the ERC-1271 magic value only when the signer equals _OWNER. _OWNER is an immutable set in the constructor (lines 11, 17); the bytecode holds 0xa98f85f5... as that immutable. The contract is not a proxy and has no upgrade function, so no function can replace the owner. The recovery forwards all gas (ECDSA.sol staticcall(gas(), 0x1, ...)), so nothing fails under EIP-8151 with nobody migrating. Every other function (arbitraryCalls, transfer, rescueEther, approve, unwrapTo) checks msg.sender == _OWNER (line 22), which an account with real code still passes by calling directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: isValidSignature has none (lines 26-35); the library's recoverOrIsValidSignature is not used here.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover forwards gas() to the precompile; the only 5,000-gas constant is SafeERC20's raw call limit, not the precompile.
- Ruled out: a direct path for the same act: the owner keeps every owner function by direct call, but this contract has no on-chain way to approve an order or permit made in its name other than the signature check.
- Ruled out: a key that can be replaced: _OWNER is immutable, the address is not a proxy, and upgradeTo is absent, so the row's old issue (upgrade-only) is wrong: the signer is fixed in the code.
- Ruled out: use at the block: the address holds no ETH and no priced token; it is dormant but the owner key is live, so the path stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
