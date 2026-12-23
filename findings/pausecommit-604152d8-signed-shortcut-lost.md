---
id: pausecommit-604152d8-signed-shortcut-lost
format: 2
title: Signed payment commits need a vouching payer once the account takes code
status: confirmed
severity: INFORMATIONAL
justification: Only the payer's account could vouch for the signature, and the payer gains by not vouching.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x604152d82fd031ccd8d27f26c5792ac2cd328bf4'
  name: PAUSECommit
  code: verified
  code_url: https://etherscan.io/address/0x604152d82fd031ccd8d27f26c5792ac2cd328bf4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell payers to settle or revoke signed intents before their accounts take real code; afterwards they pay
  by direct transfer.
evidence_level: source
checks:
- id: recipient-gate
  source: '0x604152d82fd031ccd8d27f26c5792ac2cd328bf4'
  file: PauseCommitV2.sol
  line: 68
  has: 'require(msg.sender == to, "PAUSECommit: only recipient can commit");'
  says: a payment can be committed only by the recipient named in the intent
  for:
  - justification
  - what
- id: compare
  source: '0x604152d82fd031ccd8d27f26c5792ac2cd328bf4'
  file: PauseCommitV2.sol
  line: 93
  has: require(signer == from
  says: the recovered address must equal the payer named in the intent
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x604152d82fd031ccd8d27f26c5792ac2cd328bf4'
  file: PauseCommitV2.sol
  line: 165
  has: address recovered = ecrecover(digest, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-2
  - what
- id: pull
  source: '0x604152d82fd031ccd8d27f26c5792ac2cd328bf4'
  file: PauseCommitV2.sol
  lines:
  - 171
  - 184
  has: transferFrom(address,address,uint256)
  says: a passing commit moves the payer's tokens to the recipient with the token's transferFrom
  for:
  - evidence-1
  - justification
  - what
- id: revoke
  source: '0x604152d82fd031ccd8d27f26c5792ac2cd328bf4'
  file: PauseCommitV2.sol
  line: 117
  has: 'require(msg.sender == from, "PAUSECommit: only sender can revoke");'
  says: the payer alone can cancel a pending intent by calling from its own account, no signature needed
  for:
  - action
  - evidence-3
- id: state
  source: '0x604152d82fd031ccd8d27f26c5792ac2cd328bf4'
  file: PauseCommitV2.sol
  lines:
  - 13
  - 14
  has: mapping(bytes32 => bool)
  says: 'the whole mutable state is the two per-intent flags: no owner, pause or setting exists'
  for:
  - notes
- id: no-1271
  bytecode: '0x604152d82fd031ccd8d27f26c5792ac2cd328bf4'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
- id: no-1271-legacy
  bytecode: '0x604152d82fd031ccd8d27f26c5792ac2cd328bf4'
  has: '0x20c13b0b'
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-2
- id: domain
  call: '0x604152d82fd031ccd8d27f26c5792ac2cd328bf4'
  fn: domainSeparator()(bytes32)
  is: '0x5c7b4b6a3273e3989cfb461cb5d39291e983fd2906473a6e81dbcb136964ad92'
  says: the deployed contract's payment domain matches the verified source's constants
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: eip-vouch
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets an account with real code vouch for one signature only from its own code
  for:
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-604152d8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-16 is the wrong pattern for this contract. Its premise (the contract holds the user''s
    own funds or rights, only the user''s own signature releases them, and they stay locked after migration) fails
    here: the address holds nothing, the pull takes the payer''s wallet balance through the token''s ordinary allowance,
    and the card''s own action line says payers pay by direct transfer afterwards. patterns.md, Choosing between
    patterns step 3, files a signed path whose act the holder can still d (the card was edited after this answer)'
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A signed-payment-commit contract (PAUSE Protocol domain), verified source at the block, holding
    nothing: a recipient commits a payer''s signed EIP-712 intent and the contract pulls the payer''s tokens on
    the recovered signature. The census read the row as own-signature-only-exit and not covered (third-party); the
    author kept PQ-16 with third-party, and the refuter agreed with every judgment but the pattern: the payer can
    still pay by a direct token transfer, so the signed commit is a shortcut beside a direct path, which the choosing
    rules file as signed-shortcut-lost (PQ-19). The card keeps INFORMATIONAL, impact liveness and unfixed: third-party
    - the payer gains by staying silent, so the vouch is its to give and will not come - and its action tells payers
    to settle or revoke intents before their accounts take code. The refuter''s 13 attempts and checks all ran;
    the direct-path attempt decided the pattern.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The recipient gate, the recovery-then-pull lines and the signature-free revoke settle the card; the payer-gains reason settles the third-party reading beside the direct-transfer path."
  claims: "756ecaa05bd1106c3634e5e8fb3bde09d3e1fff4357a286bde1680ece502a55a"
related: []
---

## What happens

A recipient commits a payer's signed payment intent; the contract pulls the payer's tokens on the payer's recovered signature. A payer whose account takes real code stops recovering in the commit; the payer gains by staying silent, so the recipient goes unpaid. A direct transfer never needed it.

## Evidence

- [commit](https://etherscan.io/address/0x604152d82fd031ccd8d27f26c5792ac2cd328bf4#code) requires the recovered signer to equal the intent's payer, then pulls the payer's tokens with the token's transferFrom.
- [_recover](https://etherscan.io/address/0x604152d82fd031ccd8d27f26c5792ac2cd328bf4#code) recovers with the ecrecover precompile; the code holds no ERC-1271 path, and an EIP-7702 delegation still recovers.
- [revoke](https://etherscan.io/address/0x604152d82fd031ccd8d27f26c5792ac2cd328bf4#code) cancels a pending intent from the payer's own account, with no signature.

## Reviewer notes

### Mechanism

commit (lines 58-100) requires msg.sender == to (line 68), block.timestamp <= expiry (line 69) and chainId == block.chainid (line 70), rebuilds the EIP-712 digest with the constructor's domain separator (lines 44-54, 85-87), refuses a used or revoked digest (lines 89-90), recovers the signer (line 92) and requires it to equal the from parameter (line 93), marks the digest used (line 95) and calls _safeTransferFrom (line 97), which makes the token's transferFrom(from, to, amount) call (lines 177-184). _recover (lines 146-169) requires a 65-byte signature, normalizes v, calls the ecrecover precompile (line 165) and requires the recovery to return a signer (line 166). revoke (lines 108-142) requires only msg.sender == from (line 117) and marks the digest revoked; it reads no signature. The whole mutable state is the two per-intent flags (lines 13-14) beside the immutable domain separator...

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the runtime code holds no ERC-1271 isValidSignature selector (final or legacy) and the source's only recovery is the ecrecover call; a signer with code is never asked through a contract interface.
- Ruled out: direct-path: the payer needs no signature to pay the same recipient, a plain token transfer from its own account does it, so the signed rail is not its only way out; that is why the impact is the dead rail and not locked funds.
- Ruled out: rechecked-later: the signature is checked and used in the same call (lines 92-97), and the payer can cancel a pending intent by calling revoke (line 117), so migrating adds nothing for the payer: a notice, not a rated re-check finding.
- Ruled out: path-closed: nothing closes the path: no pause, owner or setting exists (the mutable state is the two per-intent flags), so no dead key could make this moot.
- Ruled out: breaks-by-itself: nothing fails while payers keep plain accounts, the recovery is an ordinary ecrecover call with no fixed gas amount.
- Ruled out: wrong-code: the on-chain domain separator call returns the value the verified source's constants give, so the cited source is the code that runs.
- Ruled out: value-whose: the address held 0.00 ETH and no priced tokens at the block, and the source shows no function that takes custody; the only token movement is the payer-to-recipient transferFrom.
- Ruled out: Pattern corrected per the refuter: the payer can still pay by a direct transfer, so the signed commit is a shortcut beside a direct path (the choosing rules file it as PQ-19, not PQ-16, whose premise is the holder's own locked funds).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
