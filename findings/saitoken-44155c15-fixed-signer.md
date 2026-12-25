---
id: saitoken-44155c15-fixed-signer
format: 2
title: Airdrop claimants lose their claims if the fixed claim signer takes real code
status: confirmed
severity: CRITICAL
justification: "If the signing key's account takes real code, the unclaimed SAI locks for good: nothing can replace the key."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  name: SaiToken
  code: verified
  code_url: https://etherscan.io/address/0x44155c15a12dc786739d2485cc0a27fc33dede44#code
  copies: 1
  upgradeable: "no"
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
unfixed: third-party
action: Keep the claim signer's account free of real code while claims are open; this contract cannot replace its key.
evidence_level: source
checks:
- id: sig
  source: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  file: src/SaiToken.sol
  line: 49
  has: require(ecrecover(digest, v, r, s) == cSigner, "Invalid Signer");
  says: claim recovers the signature with ecrecover and requires the signer stored in the contract
  for:
  - evidence-1
  - justification
  - what
- id: key
  source: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  file: src/SaiToken.sol
  line: 14
  has: address private cSigner = 0xAC35FD9BE64708b3e6dAEB6f5214D299FB41F0CD;
  says: the signer is a private variable set in its declaration at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot
  storage: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  slot: '0x4'
  is: '0x000000000000000000000000ac35fd9be64708b3e6daeb6f5214d299fb41f0cd'
  says: storage slot 4 holds the signer address
  for:
  - evidence-1
- id: setbots
  source: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  file: src/SaiToken.sol
  lines:
  - 31
  - 35
  has: bots[_bots[i]] = _isBot;
  says: the only owner function writes the bots map, not the signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address, so nobody can call the owner function
  for:
  - action
- id: eoa
  code: '0xac35fd9be64708b3e6daeb6f5214d299fb41f0cd'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: noproxy
  storage: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - what
- id: noupgrade
  selector: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - what
- id: send
  source: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  file: src/SaiToken.sol
  line: 53
  has: SafeTransferLib.safeTransfer(address(this), msg.sender, _amount*10**decimals());
  says: a valid claim sends tokens from the contract to the caller
  for:
  - what
  - justification
- id: caller-digest
  source: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  file: src/SaiToken.sol
  line: 48
  has: bytes32 digest = keccak256(abi.encodePacked(msg.sender, _amount));
  says: the signed digest names the caller, so each claimant sends the signer's signature in their own transaction
  for:
  - what
  - justification
- id: poolsrc
  source: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  file: src/SaiToken.sol
  line: 20
  has: _mint(address(this), 2*10**(8+decimals()));
  says: 200 million tokens were minted to the contract itself for claims
  for:
  - notes
- id: pool
  call: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  is: 199990872000000000000000000
  says: the contract holds 199.99 million SAI
  for:
  - evidence-2
- id: claimtx
  tx: '0x59374aeae374fe46415aca52a24c316dec01c3fb9d253ccce138252abd284f03'
  to: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  ok: true
  says: a claim call to this contract succeeded
  for:
  - evidence-2
- id: no-upgradeto
  selector: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - justification
- id: no-upgradetoandcall
  selector: '0x44155c15a12dc786739d2485cc0a27fc33dede44'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-44155c15, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Airdrop claims stop if the claim signer''s account moves to real code. StockAI''s token releases
    airdrop tokens when one fixed key signs the claim, checked with ECDSA. Today the signer is a plain account;
    if it moves to real code, claims fail for everyone. The source has no function that changes the key; an EIP-7702
    delegation keeps working. Keep the claim signer''s account free of real code; this contract cannot replace its
    key. An EIP-7702 delegation INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree. Reader
    (overnight rule): whose set to null (no check shows whose money it is).'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (SaiToken.sol:45-54) needs ecrecover to equal cSigner (line 14, slot 4), which nothing writes; owner is zero (check owner): claimants lose and cannot make it vouch"
  claims: "253a8b1fe52e8d639d984a9727702627ccc7e0023d0a511fa684782bf1eb96ff"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: claimants lose, and nothing replaces the key or the code. The checks were re-read at the card's block."
  claims: "11e519d92c58c3f35db1b0a2252fb2bbfe7129b3891015a76cbba1bb06cdcc34"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: claimants' 199.99M SAI locks for good; the claim signer is fixed, the owner is zero and no upgrade exists; checks re-ran at the block."
  claims: "11e519d92c58c3f35db1b0a2252fb2bbfe7129b3891015a76cbba1bb06cdcc34"
related: []
---

## What happens

StockAI's token pays airdrop claims to each claimant who sends, in their own transaction, a signature from one key set at deployment; nothing can replace it. If its account takes real code, claims fail: a warm signer does not help, and only that key's own account can vouch, not the claimant's.

## Evidence

- [claim](https://etherscan.io/address/0x44155c15a12dc786739d2485cc0a27fc33dede44#code) pays out only if ecrecover returns the stored signer, set at deployment.
- [A real claim](https://etherscan.io/tx/0x59374aeae374fe46415aca52a24c316dec01c3fb9d253ccce138252abd284f03) succeeded here; the contract holds 199.99 million SAI.

## Reviewer notes

### Mechanism

claim(amount, v, r, s) (SaiToken.sol, lines 45-54) hashes msg.sender and the amount, recovers with ecrecover and requires the result to equal cSigner, a storage variable initialised in its declaration (line 14; slot 4 holds 0xac35...f0cd). The only functions of the contract are setBots (writes the bots map, owner only, and the owner is the zero address), burn, claim and the Solady ERC20 functions; none writes cSigner. Not a proxy (EIP-1967 slot empty, no upgradeTo selector). Under EIP-8151 ecrecover returns nothing for a signer with real code, so claim reverts with Invalid Signer for everybody. The pool is the 200M SAI minted to the contract at deployment (line 20); only claim moves it out, so the unclaimed rest stays locked if the signer cannot sign. The signer has never sent a transaction (nonce 0), so it is presumed live; who holds it is not shown.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim that a function replaces the key (setBots): it writes the bots map only, and the owner is the zero address.
- Ruled out: an ERC-1271 path: claim calls ecrecover alone (line 49).
- Ruled out: a direct path: claim has no way to act without the signature (lines 45-54).
- Ruled out: the Solady ERC20 permit (ecrecover for token holders) is a separate signed-shortcut-lost notice with approve beside it, not folded in here.
- Ruled out: breaks by itself: no fixed gas amount; the recovery is a plain ecrecover call, so nothing fails with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3445: kept with unfixed: third-party: claimants send the fixed signer's signature, and only that key's own account could vouch.
- 2026-12-25: #5326: INFORMATIONAL to CRITICAL under R3/R4 (the owner, 2026-12-25): claimants lose, and nothing replaces the key or the code.
