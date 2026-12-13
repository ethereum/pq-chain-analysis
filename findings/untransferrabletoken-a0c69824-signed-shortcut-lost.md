---
id: untransferrabletoken-a0c69824-signed-shortcut-lost
format: 2
title: GoatNFTPoints holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0c69824c820f36ca32666462405ea85f414409f'
  name: UntransferrableToken
  code: verified
  code_url: https://etherscan.io/address/0xa0c69824c820f36ca32666462405ea85f414409f#code
  copies: 2
  family: 9bfe12b95177db5fb0e67cf1b4b40d98
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10394
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: token-name
  call: '0xa0c69824c820f36ca32666462405ea85f414409f'
  fn: name()(string)
  args: []
  is: GoatNFTPoints
  says: the token's name on chain is GoatNFTPoints
  for:
  - what
- id: recover
  source: '0xa0c69824c820f36ca32666462405ea85f414409f'
  file: lib/contracts/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-owner
  source: '0xa0c69824c820f36ca32666462405ea85f414409f'
  file: lib/contracts/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 67
  has: _approve(owner, spender, value);
  says: permit grants an allowance over the holder's own tokens
  for:
  - whose
- id: approve-body
  source: '0xa0c69824c820f36ca32666462405ea85f414409f'
  file: lib/contracts/lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa0c69824c820f36ca32666462405ea85f414409f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa0c69824c820f36ca32666462405ea85f414409f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a0c69824, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GoatNFTPoints (verified UntransferrableToken): permit accepts only the holder''s own ECDSA signature
    with no ERC-1271 path; a direct approve gives the same allowance. A PQ-19 migration notice, INFORMATIONAL (was
    LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (ERC20Permit.sol:64-65), no 1271 selector in code, and approve (ERC20.sol:136-138) sets the same allowance directly"
  claims: "abac1412d6a4beed8390f0689c5ef70936a3406eeac8ae8b1c3c16e0325029c0"
related: []
---

## What happens

The GoatNFTPoints token lets a holder approve a spender by an ECDSA-signed permit, or directly with approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa0c69824c820f36ca32666462405ea85f414409f#code) recovers the signer with ECDSA and requires it to equal the holder; no ERC-1271 path exists.
- [approve](https://etherscan.io/address/0xa0c69824c820f36ca32666462405ea85f414409f#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 49-68) builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover, requires it to equal owner, then calls _approve(owner, spender, value). approve (ERC20.sol, lines 136-140) calls _approve(msg.sender, spender, amount) directly. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for it, while approve stays open. Transfers are restricted at the block: address(0) lacks TRANSFER_ROLE, so a transfer needs the sender or the recipient to hold that role (_beforeTokenTransfer); this limits what an allowance can do but does not change the permit path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery through OpenZeppelin ECDSA (no fixed gas amount), and the dossier lists no replays failing under EIP-8151.
- Ruled out: a signature held and acted on later: a permit acts at once by setting an allowance; nothing rechecks it later.
- Ruled out: the contract is in use: the dossier counts 10,394 transactions calling it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
