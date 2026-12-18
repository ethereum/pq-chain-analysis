---
id: rentcoins-6bb74a69-signed-shortcut-lost
format: 2
title: RCI holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  name: Rentcoins
  code: verified
  code_url: https://etherscan.io/address/0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f#code
  copies: 1
  admin: '0xf74606c22537bc2734ebe8b247f756305505b7d5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: is-contract
  code: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  is: contract
  says: the address holds real code at the block
  for:
  - notes
- id: permit-fn
  selector: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  line: 54
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  line: 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  line: 70
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  file: '@thirdweb-dev/contracts/base/ERC20Drop.sol'
  lines:
  - 154
  - 155
  has: return msg.sender;
  says: the caller is msg.sender, with no forwarder
  for:
  - evidence-2
- id: supply
  call: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at this address at the block
  for:
  - what
- id: symbol
  call: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  fn: symbol()(string)
  is: RCI
  says: the token's symbol is RCI
  for:
  - what
- id: owner
  call: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  fn: owner()(address)
  is: '0xf74606c22537bc2734ebe8b247f756305505b7d5'
  says: the owner, who alone sets the claim conditions that let accounts mint
  for:
  - what
- id: owner-eoa
  code: '0xf74606c22537bc2734ebe8b247f756305505b7d5'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: claim-closed
  call: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  fn: claimCondition()(uint256,uint256,uint256,uint256,bytes32,uint256,address,string)
  is:
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000'
  - ''
  says: 'the claim condition allows no tokens: max claimable supply and per-wallet limit are 0'
  for:
  - what
- id: max-guard
  source: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  file: '@thirdweb-dev/contracts/extension/DropSinglePhase.sol'
  line: 176
  has: if (currentClaimPhase.supplyClaimed + _quantity > currentClaimPhase.maxClaimableSupply) {
  says: a claim above the max claimable supply reverts
  for:
  - what
- id: set-claims
  source: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  file: '@thirdweb-dev/contracts/extension/DropSinglePhase.sol'
  lines:
  - 90
  - 93
  has: function setClaimConditions(
  says: setClaimConditions installs new claim conditions when the caller may
  for:
  - what
- id: owner-only
  source: '0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f'
  file: '@thirdweb-dev/contracts/base/ERC20Drop.sol'
  lines:
  - 124
  - 125
  has: return msg.sender == owner();
  says: only the owner may set claim conditions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6bb74a69, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose the signed
    path, which accepts only an ECDSA signature from the named holder with no ERC-1271 path, while the direct call
    stays open. Rentcoins (verified thirdweb ERC20Drop): dormant, supply 0 and claims closed, but the owner can
    reopen claims, so the path is not closed for good. Refuter agreed; Card check ran on the final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ECDSA signer == holder (ERC20Permit.sol:69-70), no 1271; approve uses msg.sender (ERC20.sol:136, ERC20Drop:154); supply 0, claims 0, owner EOA can reopen"
  claims: "edc2dc0ba27d7436088f4aa2a51424d88e12699e0e4d6cf9162acb08eb9fad0f"
related: []
---

## What happens

The RCI token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. It is dormant: no tokens exist and claims are closed, and its owner can open them again. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6bb74a695d9c89aadef3c9ca8f9e72c0318a164f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Rentcoins is thirdweb's ERC20Drop with nothing added. permit (ERC20Permit.sol, lines 54-73) checks only the deadline (line 63), consumes the holder's nonce, builds the EIP-712 digest and recovers the signer with ECDSA.recover (line 69), which calls the ecrecover precompile with all the gas (ECDSA.sol, line 139). The recovered address must equal the holder (line 70) before the allowance is set (line 72). approve (ERC20.sol, line 136) sets the allowance of _msgSender(), which ERC20Drop fixes to msg.sender (ERC20Drop.sol, lines 154-155). No function in the source asks the holder's account through ERC-1271. Under EIP-8151 the recovery returns no address for an account with real code, so its permit signatures are refused; an EIP-7702 delegated account still recovers. At the block the supply is 0 and the claim condition allows 0 tokens (maxClaimableSupply 0, per-wallet limit 0), so claim reverts (DropSinglePhase.sol, lines 172-181); the owner, an account without code, can set new conditions with setClaimConditions (lines 90-93, ERC20Drop.sol lines 124-125).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and no file of the source names isValidSignature.
- Ruled out: another signed function: the only recovery in the source is permit's (ERC20Permit.sol, line 69); claim checks a Merkle allowlist proof against msg.sender, not a signature (DropSinglePhase.sol, lines 60-72).
- Ruled out: a guard that closes permit: permit checks only its deadline and the nonce; ERC20Drop has no pause.
- Ruled out: a proxy: the verified source is a concrete contract with a constructor (Rentcoins.sol, lines 6-19) and no delegatecall to an implementation.
- Ruled out: a retired copy closed for good: the claim limits are zero, but setClaimConditions stays open to the owner, an account without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
