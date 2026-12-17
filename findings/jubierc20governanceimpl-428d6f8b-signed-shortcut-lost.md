---
id: jubierc20governanceimpl-428d6f8b-signed-shortcut-lost
format: 2
title: JUBIGOVI holders whose accounts take real code lose permit and delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed paths only by moving its account to real code; the direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  name: JubiERC20GovernanceImpl
  project: jubi
  code: verified
  code_url: https://etherscan.io/address/0x428d6f8bc40b955b234565e395048bf3145879cc#code
  copies: 2
  family: 78966220ca18d68aa73f516653e523c7
  upgradeable: 'no'
  admin: '0x6b2ab9f0877d83d6a87aaef9f36b0c569fb65d29'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell future holders that permit and delegateBySig stop once their account takes real code; direct approve
  and delegate calls keep working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - notes
- id: bysig-fn
  selector: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - notes
- id: delegate-fn
  selector: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - notes
- id: permit-body
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 49
  - 50
  has: function permit(
  says: permit is defined here
  for:
  - notes
- id: recover
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 137
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-body
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 167
  - 168
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - notes
- id: bysig-recover
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 183
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 160
  - 161
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  fn: paused()(bool)
  is: true
  says: token transfers are paused at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  fn: owner()(address)
  is: '0x6b2ab9f0877d83d6a87aaef9f36b0c569fb65d29'
  says: an owner is set, so the owner-only functions can be called
  for:
  - evidence-3
  - what
- id: unpause
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: contracts/tokens/JubiERC20GovernanceImpl.sol
  line: 70
  has: function unpause() public onlyOwner {
  says: unpause lifts the pause, and only the owner can call it
  for:
  - evidence-3
  - what
- id: set-minter
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: contracts/tokens/JubiERC20GovernanceImpl.sol
  line: 85
  has: function setMinter(address account, bool canMint) external onlyOwner {
  says: only the owner grants the right to mint
  for:
  - evidence-3
- id: mint-fn
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: contracts/tokens/JubiERC20GovernanceImpl.sol
  line: 96
  has: function mint(address to, uint256 amount) public onlyMinter {
  says: a minter or the owner can mint, so the token can gain holders
  for:
  - what
- id: owner-nonce
  nonce: '0x6b2ab9f0877d83d6a87aaef9f36b0c569fb65d29'
  is: 78
  says: the owner's account has sent transactions
  for:
  - notes
- id: permit-call
  call: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - '999999999999999999999'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: permit runs to its ECDSA check and reverts on a wrong signature
  for:
  - notes
- id: all-gas
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call with no fixed gas amount
  for:
  - notes
- id: team
  source: '0x428d6f8bc40b955b234565e395048bf3145879cc'
  file: contracts/tokens/JubiERC20GovernanceImpl.sol
  lines:
  - 12
  - 14
  has: jubi.io ecosystem
  says: the verified source names the jubi.io ecosystem and its factory as this template's owner
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-428d6f8b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-152, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: JUBIGOVI, an ERC-20 whose permit and delegateBySig recover a plain ECDSA signature matched to
    the holder, beside direct approve and delegate calls: a holder whose account takes real code loses the signed
    paths only, so PQ-19 migration notice, INFORMATIONAL (the study''s LOW was the bulk rule''s rating). At the
    block nothing is minted (totalSupply 0) and transfers are paused; the owner, a transacting EOA, can unpause
    and mint, so the notice is prospective. The author attributes the token to the jubi ecosystem from a verified-source
    line naming jubi.io and its factory (no explorer label) — for the lead to confirm the new team name. The study''s
    tables name a second copy of this code (family 78966220) that could not be identified through the gateway; the
    card states this address''s own state and no copy row was added. Refuter agreed; no corrections.'
- who: "reader-152"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover a plain ECDSA signature matched to the holder with no ERC-1271 path, and the supply, paused, owner and selector checks re-ran ok at the block"
  claims: "ae3caa2081013d6218fd00654b5c5eb6ee329c977ea8fa025fc4b44765d25911"
related: []
---

## What happens

The JUBIGOVI token acts on an ECDSA signature that recovers the holder. Direct approve and delegate calls do the same. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working. No tokens exist and transfers are paused; the owner can unpause and mint.

## Evidence

- [permit](https://etherscan.io/address/0x428d6f8bc40b955b234565e395048bf3145879cc#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x428d6f8bc40b955b234565e395048bf3145879cc#code) delegates the ECDSA-recovered signer's votes; [approve and delegate](https://etherscan.io/address/0x428d6f8bc40b955b234565e395048bf3145879cc#code) act for the caller.
- The [token](https://etherscan.io/address/0x428d6f8bc40b955b234565e395048bf3145879cc#readContract) has no supply and is paused at the block; its owner can unpause it and set minters.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 49-68) checks the deadline, hashes the EIP-712 permit message with the holder's next nonce and the token's domain, and recovers the signer with ECDSA.recover (line 64), a plain ecrecover given all remaining gas (ECDSA.sol, line 139). It reverts unless the recovered address equals the owner argument (line 65), then sets that holder's allowance. approve (ERC20.sol, lines 136-140) sets the caller's own allowance with no signature. delegateBySig (ERC20Votes.sol, lines 167-184) recovers the signer the same way (line 176), checks the nonce (line 182) and moves the recovered signer's votes to the delegatee (line 183). delegate (lines 160-162) moves the caller's own votes. Nothing in the code asks a holder's account: neither isValidSignature selector is present. At block 26,438,999 totalSupply is 0 and transfers are paused (the constructor pauses the token); owner() is 0x6B2aB9f0877d83D6A87AAeF9f36B0C569Fb65d29, an account without code that has sent 78 transactions. unpause (line 70) and setMinter (line 85) are owner-only, and mint (line 96) is minter-or-owner-only, so the token can still go live; until then nobody holds it and the signed paths have nobody to serve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig have none, and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure for everyone on activation day: the recoveries are plain ecrecover calls given all remaining gas (ECDSA.sol line 139), with no fixed gas amount.
- Ruled out: a closed path: the token is paused with no supply, but unpause and setMinter are owner-only, the owner is set and has transacted, so the token can still start.
- Ruled out: an implementation used only behind proxies: this address is not a proxy, holds its own token state and was constructed with its name and symbol.
- Ruled out: another signed function: the only signature recoveries in the verified source are permit and delegateBySig, and the ECDSA library they call.
- Ruled out: the family's other copy: this card reads this address only; a second address runs this code and is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
