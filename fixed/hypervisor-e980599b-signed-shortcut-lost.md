---
id: hypervisor-e980599b-signed-shortcut-lost
format: 2
title: Hypervisor shares lose permit for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  name: Hypervisor
  code: verified
  code_url: https://etherscan.io/address/0xe980599bf7fa44230c58c270d30cb30c3db7f99a#code
  copies: 3
  family: 842a53d9c25ba5e2a9104636cfed46ad
  upgradeable: 'no'
  admin: '0x1dcebc55d405725b617452df949009a1a8b7b528'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops once their accounts take real code, and to call approve directly instead.
evidence_level: source
checks:
- id: permit
  source: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 134
  - 137
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve from any account succeeds at the block
  for:
  - action
  - justification
  - what
- id: permit-open
  call: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'permit is open at the block: a bad signature reaches the signature check'
  for:
  - notes
- id: sel-permit
  selector: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - notes
- id: sel-approve
  selector: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  fn: approve(address,uint256)
  says: the runtime code has approve
  for:
  - notes
- id: mint
  source: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  file: contracts/Hypervisor.sol
  line: 157
  has: _mint(to, shares);
  says: deposit mints shares to the depositor's chosen address
  for:
  - whose
- id: supply
  call: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  fn: totalSupply()(uint256)
  is: 618671154463000
  says: shares are in circulation at the block
  for:
  - what
  - whose
- id: name
  call: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  fn: symbol()(string)
  is: xagEUR-ETH05
  says: the share token's symbol
  for:
  - notes
- id: pool
  call: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  fn: pool()(address)
  is: '0x8db1b906d47dfc1d84a87fc49bd0522e285b98b9'
  says: the Uniswap V3 pool it manages
  for:
  - what
- id: amounts
  call: '0xe980599bf7fa44230c58c270d30cb30c3db7f99a'
  fn: getTotalAmounts()(uint256,uint256)
  is:
  - 2499653700928326259
  - 1301215651913895
  says: the position holds both tokens at the block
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
- who: r-e980599b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Hypervisor xagEUR-ETH05 (verified): inherits OpenZeppelin permit with no ERC-1271 fallback; approve
    open to any holder; withdraw needs from == msg.sender, so permit gates no withdrawal. Shares in circulation,
    in use. PQ-19, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Hypervisor xagEUR-ETH05 (verified): inherits OpenZeppelin permit with no ERC-1271 fallback; approve open to any holder; withdraw needs from == msg.sender, so permit gates no withdrawal. Shares in c..."
  claims: "7b0aef80501a575f627fef5290fe48842ae68c34d1c925b63588882bf4cbfad5"
related: []
---

## What happens

This Hypervisor manages a Uniswap V3 position; its shares offer permit, an approval signed with ECDSA that anyone can submit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The holder can still call approve directly, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0xe980599bf7fa44230c58c270d30cb30c3db7f99a#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Hypervisor inherits OpenZeppelin 3.x ERC20Permit and ERC20 and overrides neither permit nor approve. permit (ERC20Permit.sol, lines 40-62) checks only the deadline, builds the EIP-712 hash with the owner's nonce, calls ECDSA.recover (ecrecover with all remaining gas, ECDSA.sol line 67) and requires the result to equal the owner; there is no ERC-1271 branch. Under EIP-8151 the precompile returns nothing for an owner with real code, so ECDSA.recover reverts and permit fails. approve (ERC20.sol, lines 134-137) sets the caller's own allowance with no signature. Shares are minted to depositors in deposit (line 157); withdraw requires from == msg.sender (line 269), so it never uses an allowance or permit. At the block the share supply is 618,671,154,463,000 units, the pool is set and the base position holds liquidity, so the address is in use; permit with a bad signature reaches the signature check (reverts 'ERC20Permit: invalid signature') and approve from any address returns true.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a path closed by a guard: permit has only its caller-chosen deadline and the per-owner nonce; no pause, flag or setter gates permit or approve (the whitelist gates deposit only, line 115), and a call with a far deadline reaches the signature check at the block.
- Ruled out: an ERC-1271 path for owners with code: ERC20Permit.permit has none (lines 40-62).
- Ruled out: a fixed gas amount: ECDSA.recover uses the Solidity ecrecover builtin, which forwards all gas, so the change breaks nothing with nobody migrating.
- Ruled out: an override of approve or permit: Hypervisor.sol defines neither; the runtime code has the selectors d505accf and 095ea7b3.
- Ruled out: an unused address: the share supply is non-zero and the base position holds tokens at the block; the dossier lists no copies by address, so none were checked.
- Ruled out: a project name: the verified source has no @author or copyright line naming a team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
