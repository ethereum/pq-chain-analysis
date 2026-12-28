---
id: governancewrappederc20-41796d2f-signed-shortcut-lost
format: 2
title: Test wrapped governance token holders lose permits once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop, for a holder who moves to real code; approve and delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99'
  name: GovernanceWrappedERC20
  code: verified
  code_url: https://etherscan.io/address/0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99#code
  copies: 2
  family: eb006fc8ae7fc7769d543be0939b1a45
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve and delegate from the account itself once it takes real code; signed permits and delegations
  stop working for it.
evidence_level: source
checks:
- id: permit-recover
  source: '0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit approves only when the ECDSA-recovered signer is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 182
  - 190
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the ECDSA-recovered signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve acts for the caller and takes no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 166
  - 168
  has: _delegate(_msgSender(), delegatee);
  says: delegate acts for the caller and takes no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20WrapperUpgradeable.sol
  lines:
  - 54
  - 60
  has: _mint(account, amount);
  says: depositFor mints wrapped tokens to anyone who deposits the underlying
  for:
  - notes
- id: name
  call: '0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99'
  fn: name()(string)
  is: Wrapped Test Token
  says: the contract is named Wrapped Test Token
  for:
  - evidence-2
  - what
- id: underlying
  call: '0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99'
  fn: underlying()(address)
  is: '0x2769f8e6093ec9c723a315403f2783b34bda797d'
  says: it wraps the token 0x2769f8e6...
  for:
  - what
- id: supply
  call: '0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99'
  fn: totalSupply()(uint256)
  is: '0'
  says: no wrapped token exists at the block
  for:
  - evidence-2
  - what
- id: u-name
  call: '0x2769f8e6093ec9c723a315403f2783b34bda797d'
  fn: name()(string)
  is: Test Token
  says: the underlying is named Test Token
  for:
  - what
- id: u-supply
  call: '0x2769f8e6093ec9c723a315403f2783b34bda797d'
  fn: totalSupply()(uint256)
  is: '0'
  says: no underlying Test Token exists at the block
  for:
  - what
- id: u-mint
  selector: '0x2769f8e6093ec9c723a315403f2783b34bda797d'
  fn: mint(address,uint256)
  says: the underlying Test Token has a mint function
  for:
  - notes
- id: init
  call: '0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99'
  fn: initialize(address,string,string)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - a
  - b
  reverts_with: 'Initializable: contract is already initialized'
  says: the contract is initialized and cannot be initialized again
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-41796d2f, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Aragon''s GovernanceWrappedERC20 as a test instance over a Test Token, neither with any supply. PQ-19,
    INFORMATIONAL. First proposed as a removal; a refuter objected that the Test Token can still be minted and wrapped
    here. The reader took that objection, and the row is a dormant notice. A fresh reading by the refuter of the
    card agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig are ECDSA-only, approve and delegate stay direct; both supplies are zero and depositFor is open, as the card says: PQ-19."
  claims: "4dac045d331a3f03c188897d8f86363dfcfd20f8d6cf393266efadb54a673376"
related: []
---

## What happens

A test wrapped governance token over a Test Token; neither has any supply today. Permit and signed vote delegation need ECDSA to recover the holder, so they stop for a holder whose account takes real code; an EIP-7702 delegation keeps working. Direct approve and delegate still work.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99#code) recover the signer with ECDSA; approve and delegate act for the caller with no signature.
- [The contract](https://etherscan.io/address/0x41796d2f40bacf66a091fc5fbdbacc2932cdbc99#readContract) is named Wrapped Test Token and its total supply is 0.

## Reviewer notes

### Mechanism

GovernanceWrappedERC20 (Aragon) initializes itself in its constructor; here with the name Wrapped Test Token over the underlying Test Token 0x2769f8e6...797d. depositFor (ERC20WrapperUpgradeable lines 54-60) pulls the underlying from the caller and mints wrapped tokens. permit (ERC20PermitUpgradeable lines 71-72) recovers the signer with ECDSAUpgradeable.recover and requires it to equal the owner; delegateBySig (ERC20VotesUpgradeable lines 182-190) delegates the votes of whatever address ECDSA recovers. No ERC-1271 path exists. Under EIP-8151 ecrecover returns nothing for an account with real code, so both signed paths fail for such a holder; approve (ERC20Upgradeable lines 141-145) and delegate (ERC20VotesUpgradeable lines 166-168) act for msg.sender. At the block both the wrapped and the underlying supply are 0, so no holder is affected today; the underlying has a mint function, so balances can appear later.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit and delegateBySig call ECDSAUpgradeable.recover only.
- Ruled out: a fixed gas amount: recovery goes through Solidity's ecrecover with all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and the contract rechecks later: a permit or delegation is used once at submission, and the holder can act directly.
- Ruled out: removal as unused: the address cannot be initialized again and holds no supply, but its underlying Test Token has a mint function and depositFor is open, so the signed paths can come into use; it is filed as a dormant notice.
- Ruled out: the other address with this code, 0x4f35431d685fa3910e0bcb2c3539cbc7e9c1b565, is a separate placeholder (Wrapped Test Token, supply 0); it is its own row if filed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
