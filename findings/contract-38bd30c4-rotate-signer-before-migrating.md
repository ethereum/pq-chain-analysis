---
id: contract-38bd30c4-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the administrator key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the administrator's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  code: decompiled
  code_url: code/0x6c1d556ab23ba795f1b408ef99a175dc7efc21b4a1628b29bb1c7e84630d564d.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xdb603e5b2169385385e294e3c1984e55530d454a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Set a new administrator with setAdministrator before the current administrator's account takes real code.
evidence_level: bytecode
checks:
- id: adminstr
  bytecode: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  has: 7369676e6174757265206e6f742066726f6d2061646d696e6973747261746f72
  says: the code holds the revert reason "signature not from administrator"
  for:
  - evidence-1
  - justification
  - what
- id: admincmp
  bytecode: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  has: 5b60035484516001600160a01b0390811661010090920416146104b5
  says: the claim compares the signer with the address kept in slot 3 above its low byte, and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: slot3
  storage: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  slot: 3
  is: '0x00000000000000000000001caa4472af8cd33edd589a6fb6e787c61f97c0ce00'
  says: the administrator is 0x1caa4472af8cd33edd589a6fb6e787c61f97c0ce and the paused byte is 0
  for:
  - evidence-1
  - what
- id: admincode
  code: '0x1caa4472af8cd33edd589a6fb6e787c61f97c0ce'
  is: empty
  says: the administrator account has no code
  for:
  - notes
- id: cap
  call: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  data: '0x539f0fa9'
  is: '0x000000000000000000000000000000000000000000002a5a058fc295ed000000'
  says: the per-claim cap is 200,000 JASMY (18 decimals)
  for:
  - what
- id: paused
  call: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - what
- id: owner
  call: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  fn: owner()(address)
  is: '0xdb603e5b2169385385e294e3c1984e55530d454a'
  says: the owner is 0xdb60...454a
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0xdb603e5b2169385385e294e3c1984e55530d454a'
  is: empty
  says: the owner is an account without code, one key
  for:
  - notes
- id: setsel
  selector: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  fn: setAdministrator(address)
  says: the code has setAdministrator
  for:
  - action
- id: setadmin
  call: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  data: '0xdf8089ef000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xdb603e5b2169385385e294e3c1984e55530d454a'
  is: 0x
  says: the owner can call setAdministrator
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setother
  call: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  data: '0xdf8089ef000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused with OwnableUnauthorizedAccount
  for:
  - notes
- id: pause
  call: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  data: '0x8456cb59'
  from: '0xdb603e5b2169385385e294e3c1984e55530d454a'
  is: 0x
  says: the owner can pause claims
  for:
  - evidence-3
  - what
- id: withdraw
  call: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  data: '0xf3fef3a3000000000000000000000000db603e5b2169385385e294e3c1984e55530d454a0000000000000000000000000000000000000000000001612da5674c35c7f4ad'
  from: '0xdb603e5b2169385385e294e3c1984e55530d454a'
  is: 0x
  says: the owner can withdraw the whole JASMY balance
  for:
  - evidence-3
  - what
- id: nonerc1271
  bytecode: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call in the code
  for:
  - what
- id: jasmy
  call: '0x7420b4b9a0110cdc71fb720908340c03f9bc03ec'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  is: '6514989806699353207981'
  says: it holds 6,514.99 JASMY
  for:
  - what
- id: token
  call: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  data: '0x8bbd6e82'
  is: '0x0000000000000000000000007420b4b9a0110cdc71fb720908340c03f9bc03ec'
  says: the reward token is JASMY
  for:
  - notes
- id: spam1155
  call: '0x35931b17f5d4a9e53fc694fcf0ea8ad5255526f9'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  - 0
  is: 1
  says: it holds one unsolicited ERC-1155 token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  is: 0
  says: it holds no ETH
  for:
  - notes
- id: claimtx
  tx: '0xdef3da2dc660f3a5916b494167e36ce7536d4a42d4b5c902c3f03a518f6ab7dd'
  to: '0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  ok: true
  says: a claim succeeded at block 25,969,018
  for:
  - evidence-2
  - what
- id: claimlog
  logs: '0x7420b4b9a0110cdc71fb720908340c03f9bc03ec'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000038bd30c4ce1ac8e4feeb16ef5e689b9da9207ade'
  from: 25969018
  to: 25969018
  count: 1
  has: a2325753b460c00000
  says: that claim moved 2,992 JASMY out of the contract
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38bd30c4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card states the 200,000 cap but not what is left: the contract holds only 6,514.99
    JASMY, which bounds any claim, and the latest claim (44,597 JASMY, block 26,378,590) reverted; it should say
    so. (the card was edited after this answer)'
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified JASMY rewards contract: claims pay only on an ECDSA signature from the stored administrator
    key, no ERC-1271; the owner key can replace it with setAdministrator. The issue is rotate-signer-before-migrating,
    not entry-by-own-signature-only. INFORMATIONAL PQ-17 candidate; live (not paused) and limited by its 6,514.99
    JASMY balance. The refuter asked the card to state what is left to pay; added with the balance check.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the claim requires the slot-3 administrator as signer; slot 3, paused() and the balance show a live path; owner-only setAdministrator rotates the key."
  claims: "8113e83b948f0f90fe69400c13ceaa9c277f444cb1786f9036e64023310df9af"
related: []
---

## What happens

It pays JASMY on a claim signed with ECDSA by its stored administrator key, up to 200,000 per claim, from the 6,514.99 it holds; it is not paused. If that key's account takes real code, claims stop until the owner, one key, sets another; the owner can also pause or withdraw.

## Evidence

- The [contract code](https://etherscan.io/address/0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade#code) rejects a claim with "signature not from administrator" unless the signer is its stored administrator.
- [A claim](https://etherscan.io/tx/0xdef3da2dc660f3a5916b494167e36ce7536d4a42d4b5c902c3f03a518f6ab7dd) paid 2,992 JASMY to its caller.
- The [owner](https://etherscan.io/address/0xdb603e5b2169385385e294e3c1984e55530d454a) can set a new administrator, pause claims and withdraw the tokens.

## Reviewer notes

### Mechanism

The claim function (selector 0xc6f6f8d4) takes a signer, v, r, s, a deadline and an amount. It requires not paused, bumps the caller's nonce (getSigNonce), hashes an EIP-712 message and recovers it through the precompile with all remaining gas. The recovered address must equal the signer argument ("signature mismatch") and the signer must equal the administrator kept in slot 3 above the paused byte ("signature not from administrator"); the amount must not exceed the cap in slot 5; then the token in slot 4 (JASMY) is transferred to the caller. setAdministrator (owner only) rewrites the administrator; pause, unpause, the cap setter and withdraw(address,uint256) are owner only (OpenZeppelin Ownable, owner in slot 0). There is no ERC-1271 path. Read at the block: administrator 0x1caa...c0ce has no code and nonce 0 (it signs off chain); owner 0xdb60...454a has no code and nonce 3; not paused; cap 200,000 JASMY; holds 6,514.99 JASMY.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Entry by one's own signature (the row's old root issue): the signer named in the call must be the stored administrator, not the caller, so this is a stored operator key.
- Ruled out: A fixed gas amount: the recovery STATICCALL passes GAS, all remaining gas.
- Ruled out: ERC-1271 for an administrator with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: A rated recheck of a held voucher: the owner alone can already pause, rotate the key or withdraw every token, so a claimant's voucher can be voided without the signer migrating.
- Ruled out: Other holdings: Etherscan lists only JASMY (ERC-20) and one ERC-1155 spam token (0x3593...26f9, id 0, balance 1, named after a phishing site) received; both balances read at the block. No ETH.
- Ruled out: The latest call (tx 0x8679f2..., block 26,378,590) reverted; its reason was not read, and it is not used here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
