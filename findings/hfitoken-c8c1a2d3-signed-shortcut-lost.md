---
id: hfitoken-c8c1a2d3-signed-shortcut-lost
format: 2
title: HFI's signed vote delegation fails for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code, and the direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  name: HFIToken
  code: verified
  code_url: https://etherscan.io/address/0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25#code
  copies: 1
  upgradeable: 'no'
  admin: '0x52509067a169b52163921f9e8bde10f4f65fc8e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Tell whoever holds the mint right: signed delegation fails for accounts that take real code; direct delegation
  keeps working.'
evidence_level: source
checks:
- id: sig-fn
  selector: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the signed delegation entry point
  for:
  - what
- id: direct-fn
  selector: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  fn: delegate(address)
  says: the deployed code has the direct delegation entry point
  for:
  - what
- id: sig-recover
  source: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  file: HFIToken.sol
  line: 912
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signed path recovers the signer with a plain ecrecover and no gas stipend
  for:
  - evidence-1
  - justification
  - what
- id: sig-zero
  source: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  file: HFIToken.sol
  line: 913
  has: 'require(signatory != address(0), "HFI::delegateBySig: invalid signature");'
  says: a zero recovery reverts the call, so a signatory with real code cannot sign here
  for:
  - action
  - justification
  - what
- id: sig-delegate
  source: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  file: HFIToken.sol
  line: 916
  has: return _delegate(signatory, delegatee);
  says: the recovered signatory becomes the delegator in the same call
  for:
  - evidence-1
  - what
- id: delegate-direct
  source: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  file: HFIToken.sol
  lines:
  - 863
  - 864
  has: return _delegate(msg.sender, delegatee);
  says: the direct path delegates the caller's votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - evidence-2
  - what
- id: mint-only
  source: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  file: HFIToken.sol
  lines:
  - 806
  - 807
  has: function mint(address _to, uint256 _amount) public onlyOwner
  says: mint creates tokens and only the contract's owner can call it
  for:
  - action
  - evidence-2
- id: owner-fn
  call: '0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25'
  fn: owner()(address)
  is: '0x52509067a169b52163921f9e8bde10f4f65fc8e8'
  says: the owner that may call mint is the farm contract at the block
  for:
  - action
  - evidence-2
- id: farm-mint-sel
  bytecode: '0x52509067a169b52163921f9e8bde10f4f65fc8e8'
  has: 40c10f19
  says: the owner contract's code carries the token's mint call
  for:
  - evidence-2
- id: farm-pools
  call: '0x52509067a169b52163921f9e8bde10f4f65fc8e8'
  fn: poolLength()(uint256)
  is: 0
  says: the owner contract's pool list is empty at the block
  for:
  - evidence-2
- id: farm-owner
  call: '0x52509067a169b52163921f9e8bde10f4f65fc8e8'
  fn: owner()(address)
  is: '0xcb497aebc868e5ab36b387cd55f7c6a40e5cd133'
  says: the owner contract's own owner is a plain address
  for:
  - action
- id: restart-key
  code: '0xcb497aebc868e5ab36b387cd55f7c6a40e5cd133'
  is: empty
  says: 'the key behind the mint has no code: it is a plain address'
  for:
  - action
- id: restart-key-nonce
  nonce: '0xcb497aebc868e5ab36b387cd55f7c6a40e5cd133'
  min: 1
  says: the key behind the mint has sent transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c8c1a2d3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HFIToken: the signed path is vote delegation by EIP-712 signature — delegateBySig recovers the signatory
    with plain ecrecover (HFIToken.sol 912, zero-recovery revert at 913, no ERC-1271 selector or stored signer)
    beside a direct delegate call (863-864). The row''s permit framing was wrong in kind but right in root issue.
    Kept as a PQ-19 migration notice, INFORMATIONAL: the token is fully dormant at the block (totalSupply 0, owner-only
    mint, owner is the farm contract 0x52509067 with poolLength 0) but the owner key 0xcb497…d133 is a live EOA
    (93 transactions) and the farm carries add+mint, so distribution can restart — a notice, not a removal; nothing
    locks. Fix: tell future holders signed delegation stops once their account takes real code; direct delegate
    stays. No corrections: author and refuter agreed; 20 refuter checks re-ran including the live owner key. The
    card leaves project and label empty — nothing verified names the team.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 16 checks re-ran ok; source shows plain ecrecover at HFIToken.sol 912 with zero-recovery revert 913 and direct delegate at 863-864, no ERC-1271 selector or stored signer; supply 0, owner-only mint, live owner key with the farm carrying add+mint \u2014 dormancy stated without overclaiming closure"
  claims: "eb9fe923ad7f184669a8ed664eda9a77606d74df3460fb52d82034178ce9a54b"
related: []
---

## What happens

HFI lets a holder delegate voting weight by a signed message or a direct call. A holder whose account takes real code loses the signed path: the recovery returns nothing; an EIP-7702 delegation keeps working. The direct call keeps working; the token has no supply at the block, so no holder exists.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25#code) recovers the signer with ECDSA and delegates the signatory's votes; a direct [delegate](https://etherscan.io/address/0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25#code) call takes the caller without a signature.
- The [token](https://etherscan.io/address/0xc8c1a2d3ba6228e044f5b7564b9752c69ca85e25#code) has no supply at the block; its mint is owner-only and its owner is a farm contract with an empty pool list.

## Reviewer notes

### Mechanism

delegateBySig (lines 876-917) builds the EIP-712 digest over the token's name, chain id and address, recovers the signatory with ecrecover (912), requires it to be non-zero (913), the nonce to equal nonces[signatory]++ (914) and now <= expiry (915), then delegates the signatory's votes to the named delegatee (916). delegate (863-864) delegates msg.sender's votes with no signature. Under EIP-8151 the recovery of an account that holds real code returns the zero address, so the require at 913 reverts with 'HFI::delegateBySig: invalid signature'; an EIP-7702 delegation still recovers. ecrecover appears once in the verified file, in delegateBySig, and neither ERC-1271 selector is in the deployed code, so the signed delegation is the one signature path here. The supply can only grow: mint (806-808) is the file's only call to _mint, the constructor mints nothing and _burn is never called, so a total supply of 0 at the block means mint has never run and no address can hold HFI. The owner that may call mint reads 0x52509067a169b52163921f9e8bde10f4f65fc8e8, a farm-style contract whose code carries the token's mint call and whose pool list is empty (poolLength() reads 0); its own owner reads 0xcb497aebc868e5ab36b387cd55f7c6a40e5cd133, a plain address that has sent 93 transactions, so distribution can still be started, and the signed path would stand beside the direct one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the deployed code and the file's one ecrecover is in delegateBySig; a signer with code is asked no other way.
- Ruled out: PQ-15, PQ-17, PQ-20 and PQ-21 do not fit: the recovered signatory becomes the delegator in the same call; there is no stored or immutable key and no account's own logic.
- Ruled out: PQ-14 and PQ-18 do not fit: the recovery is a plain ecrecover call with no fixed gas stipend, and the dossier lists no replay for this address.
- Ruled out: The row's permit framing: the signed path is not a token permit but vote delegation by signature beside a direct delegate call — the same beside-a-direct-call shape, still a migration notice.
- Ruled out: A not-affected removal on dormancy: the supply is zero, but the path is not closed for good — mint is owner-only and the owner, a farm contract, has a live key, so distribution can still start; the card states the dormancy.
- Ruled out: A copy in use elsewhere: the dossier reads one address running this code, so no other copy carries this fault.
- Ruled out: Dependents: the dossier's dependents read is empty, and with no supply any reader of the checkpoints sees zero.
- Ruled out: Activity: the row's 90-day read gives 0 transactions and the token emitted no event in the 2,000 blocks before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
