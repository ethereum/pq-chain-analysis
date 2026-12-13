---
id: chamber-f436e681-signed-shortcut-lost
format: 2
title: Future ARWA holders with real-code accounts would lose permit
status: confirmed
severity: INFORMATIONAL
justification: No tokens exist yet; a future holder loses only the signed way, and only by moving its account to
  real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xf436e681574220471fc72e42ae33564512dafd06"
  name: "Chamber"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf436e681574220471fc72e42ae33564512dafd06#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x818feb1d51e8681a020b2c0df4820071102fdd38"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell future holders that permit stops once their account takes real code; a direct approve keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xf436e681574220471fc72e42ae33564512dafd06'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for: [what]
- id: approve-fn
  selector: '0xf436e681574220471fc72e42ae33564512dafd06'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for: [action, evidence-2, justification, what]
- id: no-1271
  bytecode: '0xf436e681574220471fc72e42ae33564512dafd06'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [evidence-1, what]
- id: no-1271-shifted
  bytecode: '0xf436e681574220471fc72e42ae33564512dafd06'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted isValidSignature selector of OpenZeppelin 5.6
  for: [evidence-1, what]
- id: permit-body
  source: '0xf436e681574220471fc72e42ae33564512dafd06'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: permit is defined here
  for: [evidence-1, what]
- id: recover
  source: '0xf436e681574220471fc72e42ae33564512dafd06'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for: [action, evidence-1, justification, what]
- id: match
  source: '0xf436e681574220471fc72e42ae33564512dafd06'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for: [evidence-1, justification, what]
- id: approve-body
  source: '0xf436e681574220471fc72e42ae33564512dafd06'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for: [action, evidence-2]
- id: name
  call: '0xf436e681574220471fc72e42ae33564512dafd06'
  fn: name()(string)
  is: Arch Real World Assets
  says: the token's name is Arch Real World Assets
  for: [what]
- id: symbol
  call: '0xf436e681574220471fc72e42ae33564512dafd06'
  fn: symbol()(string)
  is: ARWA
  says: the token's symbol is ARWA
  for: [what]
- id: supply
  call: '0xf436e681574220471fc72e42ae33564512dafd06'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at this address
  for: [what, justification, notes]
- id: mint-guard
  source: '0xf436e681574220471fc72e42ae33564512dafd06'
  file: lib/chambers/src/Chamber.sol
  lines: [97, 98]
  has: require(isWizard(msg.sender), "Must be a wizard");
  says: onlyWizard admits only the chamber's wizards
  for: [notes]
- id: mint-fn
  source: '0xf436e681574220471fc72e42ae33564512dafd06'
  file: lib/chambers/src/Chamber.sol
  line: 376
  has: function mint(address _recipient, uint256 _quantity) external onlyWizard nonReentrant
  says: mint is open only to a wizard
  for: [notes]
- id: wizards
  call: '0xf436e681574220471fc72e42ae33564512dafd06'
  fn: getWizards()(address[])
  is:
  - '0x60f56236cd3c1ac146bd94f2006a1335baa4c449'
  - '0xdd5211d669f5b1f19991819bbd8b220dbbf8062e'
  - '0x13541ea37cfb0ce3bff8f28d468d93b348bcddea'
  says: the chamber has three wizards
  for: [notes]
- id: managers
  call: '0xf436e681574220471fc72e42ae33564512dafd06'
  fn: getManagers()(address[])
  is:
  - '0x818feb1d51e8681a020b2c0df4820071102fdd38'
  says: the chamber has one manager
  for: [notes]
- id: add-wizard
  source: '0xf436e681574220471fc72e42ae33564512dafd06'
  file: lib/chambers/src/Chamber.sol
  lines: [242, 243]
  has: require(god.isWizard(_wizard), "Wizard not validated in ChamberGod");
  says: a manager adds only a wizard ChamberGod validates
  for: [notes]
- id: is-chamber
  call: '0x0c9aa1e4b4e39da01b7459607995368e4c38cfef'
  fn: isChamber(address)(bool)
  args: ['0xf436e681574220471fc72e42ae33564512dafd06']
  is: true
  says: ChamberGod lists this chamber
  for: [notes]
- id: unlocked
  storage: '0xf436e681574220471fc72e42ae33564512dafd06'
  slot: 17
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the chamber's lock state is UNLOCKED
  for: [notes]
- id: issue-guard
  source: '0x60f56236cd3c1ac146bd94f2006a1335baa4c449'
  file: lib/chambers/src/IssuerWizard.sol
  lines: [136, 140]
  has: require(chamberGod.isChamber(address(_chamber)), "Chamber invalid"); require(_quantity > 0, "Quantity must be greater than 0"); _chamber.lockChamber(); _chamber.mint(msg.sender, _quantity);
  says: issue mints to any caller for a listed chamber and a quantity above zero
  for: [notes]
- id: issue-pay
  source: '0x60f56236cd3c1ac146bd94f2006a1335baa4c449'
  file: lib/chambers/src/IssuerWizard.sol
  lines: [146, 148]
  has: IERC20(constituent).safeTransferFrom( msg.sender, address(_chamber), _requiredConstituentsQuantities[i]
  says: the caller pays every constituent into the chamber
  for: [notes]
- id: issuer-god
  storage: '0x60f56236cd3c1ac146bd94f2006a1335baa4c449'
  slot: 1
  is: '0x0000000000000000000000000c9aa1e4b4e39da01b7459607995368e4c38cfef'
  says: the issuer wizard trusts ChamberGod
  for: [notes]
- id: fee-on
  call: '0xdd5211d669f5b1f19991819bbd8b220dbbf8062e'
  fn: getLastCollectTimestamp(address)(uint256)
  args: ['0xf436e681574220471fc72e42ae33564512dafd06']
  is: 1736370107
  says: the streaming fee wizard has a fee state for this chamber
  for: [notes]
- id: fee-share
  source: '0xdd5211d669f5b1f19991819bbd8b220dbbf8062e'
  file: lib/chambers/src/StreamingFeeWizard.sol
  line: 285
  has: uint256 a = _currentSupply * inflation;
  says: the fee minted is a share of the current supply
  for: [notes]
sources:
- study: eip-8151-impact
  who: "skylenet:T-01a262f8"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires the holder (ERC20.sol 130, 154); no 1271 selector; approve (68) stays; supply 0 with issue path open (unlocked, listed, IssuerWizard 136-148) read."
  claims: "ea620031e9244040e010245dced539dba40061643a3c15cbda7e8f19c841566b"
related:
- chamber-d1ce69b4-signed-shortcut-lost
---

## What happens

The Arch Real World Assets (ARWA) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. No tokens exist yet. A future holder whose account takes real code could no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf436e681574220471fc72e42ae33564512dafd06#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf436e681574220471fc72e42ae33564512dafd06#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) recovers the signer on line 130; the recovered address must equal the holder (line 154) before the allowance is set. approve (line 68) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- totalSupply() is 0 at block 26,438,999: no holder exists, so nobody signs a permit here today.
- Who can mint: mint is onlyWizard (Chamber.sol lines 97-98, 376). The one manager adds only wizards ChamberGod validates (lines 242-243).
- The path to a supply is open: ChamberGod lists this chamber, its lock state is UNLOCKED, and the IssuerWizard's issue mints to any caller for a quantity above zero once it pays each constituent in (IssuerWizard.sol lines 136-148). The streaming fee wizard has a fee state for this chamber, but the fee it mints is a share of the supply (StreamingFeeWizard.sol line 285), which is zero.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judgment written, with every fact read at this address.
- 2026-12-12: #1971: re-read at this address; every check passes; removed a sentence comparing to another card; dormant (supply 0) with the issue path open.
- 2026-12-12: #1971: second reader confirmed after an independent reviewer pass.
