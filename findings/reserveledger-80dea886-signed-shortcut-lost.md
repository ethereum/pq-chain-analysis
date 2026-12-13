---
id: reserveledger-80dea886-signed-shortcut-lost
format: 2
title: Reserve Ledger Euro holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed approval; approve stays open, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80dea886572d59b8a99a8cec432454bd5c6159e6'
  name: ReserveLedger
  code: verified
  code_url: https://etherscan.io/address/0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744#code
  proxy_of: '0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744'
  copies: 1
  upgradeable: 'yes'
  admin: '0x867de9866e4c951a659890863bd75cdbfab8a9e6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that approve from that account still
  works.
evidence_level: source
checks:
- id: inherits
  source: '0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744'
  file: src/v3/StablecoinTemplateV3Base.sol
  line: 37
  has: ERC20PermitUpgradeable,
  says: the token's base contract inherits OpenZeppelin's ERC-20 permit extension
  for:
  - what
- id: permit-init
  source: '0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744'
  file: src/v3/StablecoinTemplateV3Base.sol
  line: 125
  has: __ERC20Permit_init(_name);
  says: initialization sets up the permit domain under the token's name
  for:
  - notes
- id: permit-recover
  source: '0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: permit sets the allowance the owner signed for
  for:
  - notes
- id: approve
  source: '0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 152
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-storage
  source: '0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 303
  - 315
  has: $._allowances[owner][spender] = value;
  says: an approval is a plain allowance write with no pause or blocklist check
  for:
  - notes
- id: ecrecover
  source: '0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744'
  file: dependencies/@openzeppelin-contracts-5.3.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin, which forwards all gas, so no gas amount is fixed
  for:
  - notes
- id: erc1271
  selector: '0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no function with the ERC-1271 selector exists in the code that runs
  for:
  - what
- id: impl-slot
  storage: '0x80dea886572d59b8a99a8cec432454bd5c6159e6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744'
  says: the proxy's implementation is the verified ReserveLedger code
  for:
  - evidence-3
- id: name
  call: '0x80dea886572d59b8a99a8cec432454bd5c6159e6'
  fn: name()(string)
  is: Reserve Ledger Euro
  says: the proxy is initialized and answers the token's name
  for:
  - evidence-3
- id: supply
  call: '0x80dea886572d59b8a99a8cec432454bd5c6159e6'
  fn: totalSupply()(uint256)
  is: '1676469020000'
  says: the token's total supply at the block is 1.68 million units
  for:
  - evidence-3
  - what
- id: paused
  call: '0x80dea886572d59b8a99a8cec432454bd5c6159e6'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: quiet
  logs: '0x80dea886572d59b8a99a8cec432454bd5c6159e6'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no transfer was logged in the 2,000 blocks to the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-80dea886, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Reserve Ledger Euro 0x80dea886, an EIP-1967 proxy whose implementation 0x1d83d3a4 has verified
    source read at the block: permit recovers the holder with ECDSA and requires the recovered address to be the
    permit owner, with no ERC-1271 entry point, so a holder whose account takes real code loses the gasless approval
    while approve from that account still sets the same allowance; nothing is locked, so the study''s LOW becomes
    INFORMATIONAL (PQ-19, impact liveness). The token is live (1,676,469.02 units at 6 decimals, not paused) and
    a live permit succeeds at the block while an owner-mismatch one reverts. The verified source names no team,
    so project and label stay empty rather than guessed. One fresh refuter read the card, ran 21 checks and agreed
    with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and refuses a holder with real code (ERC20PermitUpgradeable.sol:66-69), approve stays direct (ERC20Upgradeable.sol:149), and the proxy is live and unpaused at the block."
  claims: "99c5b2f84e837c10a7e7486001be51fb9011701d3adebdb93c0d5de68f64cfdf"
related: []
---

## What happens

Reserve Ledger Euro lets a holder approve a spender with an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. At the block its total supply is 1.68 million units and it is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744#code) sets the caller's own allowance and takes no signature.
- The [token's proxy](https://etherscan.io/address/0x80dea886572d59b8a99a8cec432454bd5c6159e6#code) runs this code and answers with the token's name and supply.

## Reviewer notes

### Mechanism

The proxy delegates to ReserveLedger (EIP-1967 implementation 0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744), which inherits OpenZeppelin 5.3 ERC20PermitUpgradeable (StablecoinTemplateV3Base line 37) and initializes the permit domain with the token name (line 125). permit (ERC20PermitUpgradeable lines 49-72) checks the deadline, hashes the Permit struct with the owner's next nonce (line 62), recovers the signer with ECDSA.recover (line 66) and reverts unless the signer equals the owner named in the call (lines 67-69); it then calls _approve(owner, spender, value) (line 71). ECDSA.tryRecover calls the ecrecover builtin (ECDSA.sol line 148), which forwards all gas, so no gas amount is fixed. approve (ERC20Upgradeable lines 149-153) calls the same _approve for msg.sender with no signature. _approve writes $._allowances directly (lines 303-315); the template overrides _update (lines 296-304) for the pause and the blocklist, and neither permit nor approve passes through it. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts; it still approves directly. The code that runs has no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: permit compares the recovered address with the owner named in the call (ERC20PermitUpgradeable lines 66-69) and asks the account nothing; the runtime code of the implementation has no isValidSignature(bytes32,bytes) selector, so an account with real code has no other way to approve by signature.
- Ruled out: direct-path: approve (ERC20Upgradeable lines 149-153) sets the same allowance for msg.sender without a signature, so this is a notice and nothing is locked.
- Ruled out: path-closed: permit is a public function and paused() is false at the block; the pause and the blocklist guard _update, not _approve (lines 303-315), so they stop neither permit nor approve.
- Ruled out: breaks-by-itself: the recovery is the ecrecover builtin, which forwards all gas (ECDSA.sol line 148); no gas amount is fixed, and the dossier lists no replay for this code.
- Ruled out: rechecked-later: the permit is checked in the same call that uses it; no other party holds a signature this contract checks later.
- Ruled out: unused-implementation: this address is the EIP-1967 proxy, and it is initialized: name() through it reads Reserve Ledger Euro and totalSupply() is 1,676,469.02 units at the block.
- Ruled out: wrong-code: the proxy's implementation slot holds 0x1d83d3a4923f8d9efb57ddf9fffc0c24d58c3744, whose verified source is ReserveLedger.
- Ruled out: copies: the dossier counts one address with this code, so no other copy is in play.
- Ruled out: dormancy: no Transfer event was logged in the 2,000 blocks to the block; the token is quiet at the block but not closed, since permit and approve stay open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
