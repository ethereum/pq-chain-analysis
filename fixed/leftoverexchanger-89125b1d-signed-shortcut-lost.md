---
id: leftoverexchanger-89125b1d-signed-shortcut-lost
format: 2
title: LeftoverExchanger's fixed owner key stops signing if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop if the owner's account takes real code; the owner still acts directly through
  arbitraryCalls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89125b1d64648ac3c77e42dd2d30572859f8af3f'
  name: LeftoverExchanger
  label: 'deployed by 1inch: Deployer 5'
  code: verified
  code_url: https://etherscan.io/address/0x89125b1d64648ac3c77e42dd2d30572859f8af3f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Redeploy with a new owner and move orders and approvals there before the owner account 0xa3bf…2859 takes
  real code.
evidence_level: source
checks:
- id: erc1271
  source: '0x89125b1d64648ac3c77e42dd2d30572859f8af3f'
  file: contracts/LeftoverExchanger.sol
  line: 162
  has: if (ECDSA.recover(hash, signature) == _OWNER) magicValue = this.isValidSignature.selector;
  says: a signature is valid only when ECDSA recovers the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: owner-imm
  source: '0x89125b1d64648ac3c77e42dd2d30572859f8af3f'
  file: contracts/LeftoverExchanger.sol
  line: 31
  has: address private immutable _OWNER;
  says: the owner is immutable
  for:
  - evidence-1
  - justification
  - what
- id: owner-set
  source: '0x89125b1d64648ac3c77e42dd2d30572859f8af3f'
  file: contracts/LeftoverExchanger.sol
  line: 36
  has: _OWNER = owner;
  says: the owner is set only in the constructor
  for:
  - notes
- id: onlyowner
  source: '0x89125b1d64648ac3c77e42dd2d30572859f8af3f'
  file: contracts/LeftoverExchanger.sol
  line: 40
  has: if(msg.sender != _OWNER) revert OnlyOwner(_OWNER);
  says: the owner acts directly by calling from its own address
  for:
  - whose
- id: owner-const
  bytecode: '0x89125b1d64648ac3c77e42dd2d30572859f8af3f'
  has: 7f000000000000000000000000a3bf91a131fccfecc43999c9ff4612a25a572859
  says: the runtime code holds the owner 0xa3bf…2859 as a constant
  for:
  - action
  - what
- id: owner-eoa
  code: '0xa3bf91a131fccfecc43999c9ff4612a25a572859'
  is: empty
  says: the owner has no code at the block
  for:
  - action
- id: arb-onlyowner
  source: '0x89125b1d64648ac3c77e42dd2d30572859f8af3f'
  file: contracts/LeftoverExchanger.sol
  line: 40
  has: if(msg.sender != _OWNER) revert OnlyOwner(_OWNER);
  says: onlyOwner admits only _OWNER, the key isValidSignature recovers to, as caller
  for:
  - justification
  - what
- id: arb
  source: '0x89125b1d64648ac3c77e42dd2d30572859f8af3f'
  file: contracts/LeftoverExchanger.sol
  line: 86
  has: function arbitraryCalls(address[] calldata targets, bytes[] calldata arguments) public onlyOwner {
  says: the owner may make arbitrary calls from the contract
  for:
  - justification
  - what
- id: arb-call
  source: '0x89125b1d64648ac3c77e42dd2d30572859f8af3f'
  file: contracts/LeftoverExchanger.sol
  line: 92
  has: (bool success,) = targets[i].call(arguments[i]);
  says: each call goes to a caller-chosen target with caller-chosen data
  for:
  - justification
  - what
- id: approve
  source: '0x89125b1d64648ac3c77e42dd2d30572859f8af3f'
  file: contracts/LeftoverExchanger.sol
  line: 122
  has: function approve(IERC20 token, address to) external onlyOwner {
  says: the owner approves any spender for any token directly
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-89125b1d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: 1inch LeftoverExchanger (verified): isValidSignature accepts only an ECDSA signature from the immutable
    _OWNER 0xa3bf…2859 (no code, nonce 14,887), and onlyOwner admits the same address for arbitraryCalls, approve
    and transfer. Moved signer-upgrade-only MEDIUM -> signed-shortcut-lost INFORMATIONAL PQ-19. Holds no ETH. Candidate:
    whether anything still relies on its signatures (order logs). Refuter agreed with the PQ-17 card; reader added
    the direct-path checks. Re-filed 2026-12-09 by the lead''s correction on #776 (patterns.md step 3, raised on
    #818): the key holder keeps a key-gated direct path for the same act, so PQ-19 with checks of that path, not
    PQ-17 under the earlier bot-row ruling.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (LeftoverExchanger.sol:162) accepts only the immutable _OWNER, which arbitraryCalls and approve (onlyOwner, line 40) still admit directly"
  claims: "3d51b0e913b21b02da0dbb8d296a312595dcd7178b8d1692835416f26adb1c7f"
related: []
---

## What happens

This exchanger signs for itself through ERC-1271: it accepts a signature only when ECDSA recovers its owner, fixed at deployment. If the owner's account takes real code, the exchanger signs nothing; the owner still moves its tokens with arbitraryCalls and approve.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x89125b1d64648ac3c77e42dd2d30572859f8af3f#code) returns the magic value only when the recovered address equals the immutable owner.

## Reviewer notes

### Mechanism

isValidSignature (LeftoverExchanger.sol line 161-163) calls ECDSA.recover, which staticcalls the precompile with all remaining gas (no fixed gas), and returns the ERC-1271 magic value only if the result equals _OWNER. _OWNER is immutable, set in the constructor (line 36); the runtime code holds two PUSH32 address constants: the owner 0xa3bf91a131fccfecc43999c9ff4612a25a572859 and WETH 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2. The contract is not a proxy and has no setter, so only a new deployment changes the key. Every other function is onlyOwner (msg.sender == _OWNER), so the owner keeps direct control after taking real code; only the signed path is lost. The owner is an account with no code and nonce 14,887 at the block. Reader, 2026-12-09: the key holder keeps a direct path for the same act (LeftoverExchanger.sol lines 86-96 arbitraryCalls (onlyOwner: msg.sender == _OWNER, line 40) calls any target with any data; approve (122-124), transfer (126-128) and batchTransfer are onlyOwner too, so the same _OWNER moves or approves the same tokens directly.), so the notice is PQ-19 (patterns.md step 3; the lead's correction on #776).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: ECDSA.recover forwards gas() to the precompile (ECDSA.sol line 96).
- Ruled out: a replaceable key or upgrade path: _OWNER is immutable, the proxy slots are empty and the code has no upgrade function; the row's old root issue (upgrade only) is replaced by a key fixed in the code.
- Ruled out: an ERC-1271 fallback for an owner with code: isValidSignature has none (line 162).

### Questions

- Whether anything still relies on this exchanger's signature: the study's tables list no call to it in the 90 days before the block, and its signed use needs the 1inch order logs to read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
