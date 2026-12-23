---
id: sspellv1-26fa3fff-signed-shortcut-lost
format: 2
title: sSPELL holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops, for holders who move to real code; approve still works for them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26fa3fffb6efe8c1e69103acb4044c26b9a106a9'
  name: sSpellV1
  code: verified
  code_url: https://etherscan.io/address/0x26fa3fffb6efe8c1e69103acb4044c26b9a106a9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 271
  whose: users
  basis: held
activity:
  txs_90d: 101
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not a signed permit, once their accounts take
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x26fa3fffb6efe8c1e69103acb4044c26b9a106a9'
  file: sSpellV1.sol
  lines:
  - 568
  - 569
  has: ecrecover(_getDigest(keccak256(abi.encode(PERMIT_SIGNATURE_HASH, owner_, spender, value, nonces[owner_]++,
    deadline))), v, r, s) ==
  says: permit accepts the signature only if ECDSA recovers the named owner
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0x26fa3fffb6efe8c1e69103acb4044c26b9a106a9'
  file: sSpellV1.sol
  line: 572
  has: allowance[owner_][spender] = value;
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0x26fa3fffb6efe8c1e69103acb4044c26b9a106a9'
  file: sSpellV1.sol
  line: 538
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x26fa3fffb6efe8c1e69103acb4044c26b9a106a9'
  file: sSpellV1.sol
  line: 589
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: mint pulls the staked token from each staker
  for:
  - what
  - whose
- id: spell-held
  call: '0x090185f2135308bad17527004364ebcc2d37e5f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x26fa3fffb6efe8c1e69103acb4044c26b9a106a9'
  is: '5043613619572807717673104690'
  says: the contract holds the SPELL that stakers deposited
  for:
  - whose
- id: no-1271
  selector: '0x26fa3fffb6efe8c1e69103acb4044c26b9a106a9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26fa3fff, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: sSpellV1: permit accepts only an ECDSA signature from the owner named, beside a direct approve;
    no owner or admin: INFORMATIONAL under PQ-19 (was LOW). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner_ (sSpellV1.sol:567-571) then sets allowance (572); approve sets allowance[msg.sender] directly (538); no ERC-1271, no owner role"
  claims: "1c3c21f3458b68209d15c466c7d6bb460eab9c659dc55138d8e81c07c12ad733"
related: []
---

## What happens

sSPELL is staked SPELL; its permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call works for everyone.

## Evidence

- [permit](https://etherscan.io/address/0x26fa3fffb6efe8c1e69103acb4044c26b9a106a9#code) requires the ECDSA-recovered address to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (sSpellV1, lines 556-574) builds the EIP-712 digest with the owner's nonce and deadline, requires ecrecover(digest, v, r, s) == owner_ (lines 567-571), then sets allowance[owner_][spender] (line 572). approve (lines 537-542) sets allowance[msg.sender][spender] directly. transferFrom and burnFrom use the allowance; a holder can also transfer or burn its own shares directly. There is no ERC-1271 path and no owner or admin role. mint (line 578 on) pulls SPELL from stakers, so the 5.04e27 SPELL held belong to sSPELL holders; the priced value of the address is 0.15 WETH that is not part of the staking accounting.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 565-573), and the isValidSignature selector is absent from the code.
- Ruled out: a rated issue: ecrecover is a plain Solidity call that forwards all gas, so nothing breaks unless a holder moves its account to real code; the dossier lists no replays.
- Ruled out: the earlier Domain and ERC20 permit in the same file (around line 340) is library code; the deployed contract is sSpellV1.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
