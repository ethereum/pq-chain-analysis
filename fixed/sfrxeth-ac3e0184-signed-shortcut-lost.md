---
id: sfrxeth-ac3e0184-signed-shortcut-lost
format: 2
title: sfrxETH holders lose permit if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac3e018457b222d93114458476f3e3416abbe38f'
  name: sfrxETH
  project: frax-finance
  code: verified
  code_url: https://etherscan.io/address/0xac3e018457b222d93114458476f3e3416abbe38f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sfrxETH holders to use approve instead of permit before their accounts take real code; EIP-7702 delegations
  keep working.
evidence_level: source
checks:
- id: recover
  source: '0xac3e018457b222d93114458476f3e3416abbe38f'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-line
  source: '0xac3e018457b222d93114458476f3e3416abbe38f'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only the recovered owner's ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xac3e018457b222d93114458476f3e3416abbe38f'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the allowance by a direct call from the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xac3e018457b222d93114458476f3e3416abbe38f'
  file: lib/solmate/src/mixins/ERC4626.sol
  line: 51
  has: asset.safeTransferFrom(msg.sender, address(this), assets);
  says: deposits pull the holder's frxETH into the vault for shares
  for:
  - what
  - whose
- id: asset
  call: '0xac3e018457b222d93114458476f3e3416abbe38f'
  fn: asset()(address)
  is: '0x5E8422345238F34275888049021821E8E08CAa1f'
  says: the vault's asset is frxETH 0x5e84...aa1f
  for:
  - evidence-2
  - what
- id: supply
  call: '0xac3e018457b222d93114458476f3e3416abbe38f'
  fn: totalSupply()(uint256)
  is: '36911293660129285714905'
  says: about 36,911 sfrxETH shares exist
  for:
  - evidence-2
- id: frx-bal
  call: '0x5e8422345238f34275888049021821e8e08caa1f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xac3e018457b222d93114458476f3e3416abbe38f'
  is: '43360264011930395916442'
  says: the vault holds about 43,360 frxETH
  for:
  - evidence-2
  - what
  - whose
- id: team
  source: '0xac3e018457b222d93114458476f3e3416abbe38f'
  file: src/sfrxETH.sol
  line: 14
  has: '// Frax Finance: https://github.com/FraxFinance'
  says: the verified source names Frax Finance as its team
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ac3e0184, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Frax sfrxETH vault: permit accepts only an ECDSA signature from the owner, no ERC-1271; direct
    approve still works, nothing locked. Breaks only if a holder moves to real code. LOW to INFORMATIONAL, PQ-19
    migration notice. Holds 43,360 frxETH (unpriced) of holders'' deposits. depositWithSignature uses frxETH''s
    own permit and is out of this card. Project frax-finance from the source comment. Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit needs ecrecover==owner with no ERC-1271 (ERC20.sol:130,154) while approve sets the same allowance by direct call (ERC20.sol:68-69): PQ-19 fits"
  claims: "3558cf8aa1001fd48ecfc4f7709071cb7d1e88ebcd220586c73ae7b1be3c833e"
related: []
---

## What happens

Frax's sfrxETH vault holds about 43,360 frxETH for its holders and lets a holder approve a spender by ECDSA signature (permit) or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0xac3e018457b222d93114458476f3e3416abbe38f#code) sets an allowance only when the ECDSA-recovered signer is the owner; approve does it by direct call.
- [The vault](https://etherscan.io/address/0xac3e018457b222d93114458476f3e3416abbe38f#readContract) has about 36,911 sfrxETH of shares and holds about 43,360 frxETH.

## Reviewer notes

### Mechanism

permit (solmate ERC20, lines 116-160) recovers an EIP-712 Permit signature with ecrecover (line 130) and sets the allowance only when the recovered address is non-zero and equals the owner named in the call (line 154); there is no ERC-1271 path. approve (lines 68-69) sets the same allowance by a direct call from the holder. deposit (ERC4626 line 51) pulls frxETH from msg.sender and mints shares to the receiver, so the frxETH held is the holders'. depositWithSignature (sfrxETH.sol line 97) forwards a permit to the asset, frxETH 0x5e84...aa1f, for msg.sender; that signature is checked by frxETH, not here. State at the block: totalSupply 36,911.29 sfrxETH, frxETH balance 43,360.26; the tool prices neither token, so value is 0 USD.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20.sol lines 116-160).
- Ruled out: upgradeability: the scaffold read no proxy slots, no DELEGATECALL and no owner(); nothing to update, and nothing needs it since approve stays open.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all available gas, so no fixed 3,000 gas amount is in this code.
- Ruled out: depositWithSignature: its permit is frxETH's own check; approving frxETH directly and then calling deposit remains. Any notice for frxETH's permit belongs to that token.
- Ruled out: the other copy 0xc0497c07 runs the same code but is dormant (no shares); it has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
