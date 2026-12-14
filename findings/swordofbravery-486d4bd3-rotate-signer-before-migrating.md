---
id: swordofbravery-486d4bd3-rotate-signer-before-migrating
format: 2
title: SwordOfBravery airdrop claims fail if the owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: nothing breaks until the owner account itself takes real code, and the owner
  can replace the key.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x486d4bd34a66f51f69463671d9d9e950513efe9f'
  name: SwordOfBravery
  code: verified
  code_url: https://etherscan.io/address/0x486d4bd34a66f51f69463671d9d9e950513efe9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d1eebad7eff9d1dfa600f4fc42f8f74d1f5e91e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Move the owner right with transferOwnership to a key that will stay a plain key, before this account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x486d4bd34a66f51f69463671d9d9e950513efe9f'
  file: contracts/dodofrens/airdrop/SwordOfBravery.sol
  line: 27
  has: return owner() == keccak256(abi.encodePacked(addr, amt, maxAmt)).toEthSignedMessageHash().recover(signature);
  says: the claim signature is recovered with the precompile and compared with the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x486d4bd34a66f51f69463671d9d9e950513efe9f'
  file: contracts/dodofrens/airdrop/SwordOfBravery.sol
  line: 37
  has: require(isValidSignature(to, amount, maxAmt, signature), 'Invalid signature');
  says: the airdrop mints only when that signature check passes
  for:
  - evidence-1
  - what
- id: zero
  source: '0x486d4bd34a66f51f69463671d9d9e950513efe9f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 176
  has: address signer = ecrecover(hash, v, r, s);
  says: the library treats a zero recovery result as an invalid signature, so the claim reverts when the precompile
    returns nothing
  for:
  - what
- id: keyset
  call: '0x486d4bd34a66f51f69463671d9d9e950513efe9f'
  fn: owner()(address)
  is: '0x6d1eebad7eff9d1dfa600f4fc42f8f74d1f5e91e'
  says: the owner right the signature must match sat at this address at the block
  for:
  - what
- id: keycode
  code: '0x6d1eebad7eff9d1dfa600f4fc42f8f74d1f5e91e'
  is: empty
  says: the owner account held no code at the block
  for:
  - justification
  - what
- id: keylive
  nonce: '0x6d1eebad7eff9d1dfa600f4fc42f8f74d1f5e91e'
  min: 1
  says: the owner account had sent transactions by the block, so its holder can act
  for:
  - justification
- id: rotate
  source: '0x486d4bd34a66f51f69463671d9d9e950513efe9f'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 69
  - 72
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner account alone can move the owner right to another key
  for:
  - action
  - justification
  - what
- id: state
  call: '0x486d4bd34a66f51f69463671d9d9e950513efe9f'
  fn: paused()(bool)
  is: false
  says: the contract was not paused at the block, so the claim path was open
  for:
  - what
- id: use
  tx: '0x2ab2078d0223f43dc365d899067e4b61a8bccf242528269715d2e2dfc3404bf6'
  to: '0x486d4bd34a66f51f69463671d9d9e950513efe9f'
  ok: true
  says: a transfer of these tokens reached this contract and succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-486d4bd3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sword of Bravery airdrop (verified source): the airdrop mints only against a voucher signature
    recovered with plain ECDSA and compared with the stored owner(), so claims revert once that owner account (a
    live codeless EOA, nonce 104, not paused at the block) takes real code, until the owner right moves by transferOwnership
    to a key that stays plain; an EIP-7702 delegation keeps recovering. PQ-17, INFORMATIONAL (the row was LOW):
    the migration-notice shape. The card states the timing honestly: the migrated owner can still call transferOwnership
    itself (onlyOwner checks msg.sender), so the break holds only for vouchers signed in the meantime - the wording
    is ''until the owner right moves'', not ''unless rotated first''. The study''s table shows 503 recoveries of
    the owner key, none after block 15,623,703, which the agent gateway''s 2,000-block log cap could not re-run;
    the card claims no dormancy from it and a wider-window reader check is available. No team name filed: the verified
    source path says dodofrens but no source line, ref or call names a team, so project and label stay empty per
    the gate''s team-name rule and the action addresses the key holder generically. Refuter agreed with no objections
    (its own re-reads of the owner, code, nonce, pause state, selector absence and the cited transaction); reader
    settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim settled in source: airdrop (line 37) requires isValidSignature, which recovers the voucher with ecrecover and compares with stored owner() (line 27); OZ recover reverts on a zero result (ECDSA.sol:171 into _throwError:23-27), so real code at the owner account kills claims; guards read (paused false, caller==to, per-claimer maxAmt), no deadline, path live, only the owner can rotate (Ownable.sol:69-72) - PQ-17 migration notice fits."
  claims: "785958d4217ceac64535ab26080b85bf6e31981288fe387028bc70b67a300340"
related: []
---

## What happens

This token mints airdrop claims to a caller presenting a voucher its owner account signed. The voucher is recovered against the stored owner; when that account takes real code, recovery returns nothing and claims revert until the owner right moves to a plain key (a 7702 delegation still recovers).

## Evidence

- isValidSignature recovers the voucher and compares it with the stored owner; airdrop mints only when it matches. [code](https://etherscan.io/address/0x486d4bd34a66f51f69463671d9d9e950513efe9f#code)
- Holders still moved these tokens in a [transfer](https://etherscan.io/tx/0x2ab2078d0223f43dc365d899067e4b61a8bccf242528269715d2e2dfc3404bf6) that reached this contract and succeeded.

## Reviewer notes

### Mechanism

airdrop (lines 30-41) requires the caller to be the recipient, then isValidSignature (lines 21-28) recovers keccak256(abi.encodePacked(addr, amt, maxAmt)) as an EIP-191 signed-message hash with the precompile and requires the result to equal owner(); OpenZeppelin's recover reverts 'ECDSA: invalid signature' when the precompile returns the zero address (ECDSA.sol lines 171-176 and 23-27), so under EIP-8151 a claim with the owner's signature reverts once that account holds real code. owner() is the stored _owner, writable only by the owner's own transferOwnership or renounceOwnership (Ownable.sol lines 61-72). At the block the owner right sat at 0x6d1eebad7eff9d1dfa600f4fc42f8f74d1f5e91e, an account with no code that had sent 104 transactions, and the contract was not paused, so the claim path was open; every guard on the path was read: the caller-equals-recipient check, the signature, the per-claimer counter against the voucher's maxAmt, and the pause flag. The only other mint is mint() for addresses the owner flagged, which needs no signature. The study's recovery table shows 503 recoveries of that key between blocks 15,421,959 and 15,623,703 and none later, and the address's recent calls are token transfers; that history could not be re-read at the block (no wide log reads), so the card makes no dormancy claim. The recovery runs on the frame's own gas, so the change's higher recovery price is not a fixed-gas issue here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 ask to the signer's account: none; the voucher goes straight to the precompile and is compared with the stored owner (the contract's only recovery site, line 27).
- Ruled out: The fixed-gas root issue: the recovery is a plain precompile call on the frame's own gas; nothing in the code pins a gas amount.
- Ruled out: A sender-gas-limits finding: the claim caller sets its own gas limit, and the dossier lists no replay of a real claim.
- Ruled out: The voucher being a signature another party holds and acts on before the chain checks it (the rated rechecked case): the check and the mint happen in the same call.
- Ruled out: The path closed for good: at the block the contract was not paused, only its owner could pause it, and the owner right stays replaceable by its holder.
- Ruled out: Another writer of the owner right: only the owner's own transferOwnership and renounceOwnership write it; no other function moves or clears the key.
- Ruled out: The key already broken: the owner account held no code at the block, so the recovery still reaches it.
- Ruled out: A second signature path: mint() by addresses the owner flagged needs no signature, so the notice is about the voucher path alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
