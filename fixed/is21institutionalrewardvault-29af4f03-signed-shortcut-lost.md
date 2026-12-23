---
id: is21institutionalrewardvault-29af4f03-signed-shortcut-lost
format: 2
title: IS21 vault holders lose permit once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit path, and only by moving its account to real code; direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  name: IS21InstitutionalRewardVault
  project: intershare
  code: verified
  code_url: https://etherscan.io/address/0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fb6af40a9da2cb964ab24276c52d63001b65098'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly once their account takes real code; permit stops working for them.
evidence_level: source
checks:
- id: code
  code: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  is: contract
  bytes: 17092
  says: the address holds 17,092 bytes of runtime code
  for:
  - notes
- id: impl-slot
  storage: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: beacon-slot
  storage: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - notes
- id: no-upgrade-call
  selector: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall selector
  for:
  - notes
- id: erc4626
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: src/vaults/IS21InstitutionalRewardVault.sol
  line: 57
  has: ERC4626,
  says: the contract inherits ERC-4626
  for:
  - what
- id: erc20permit
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: src/vaults/IS21InstitutionalRewardVault.sol
  line: 58
  has: ERC20Permit,
  says: the contract inherits ERC20Permit
  for:
  - what
- id: symbol
  call: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: symbol()(string)
  is: isIS21
  says: the share token's symbol is isIS21
  for:
  - what
- id: permit-fn
  selector: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function selector
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: approve(address,uint256)
  says: the runtime code has the approve function selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 44
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 64
  has: if (signer != owner) {
  says: the recovered address must equal the holder or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile directly, with all remaining gas
  for:
  - justification
  - what
- id: empty
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: an empty recovery is reported as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 169
  - 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts the permit call
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 126
  - 130
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: spend
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC4626.sol
  lines:
  - 256
  - 265
  has: _spendAllowance(owner, caller, shares);
  says: a spender with allowance can withdraw or redeem the holder's shares
  for:
  - what
- id: withdraw-path
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: src/vaults/IS21InstitutionalRewardVault.sol
  lines:
  - 997
  - 1002
  has: super._withdraw(caller, receiver, owner_, assets, shares);
  says: a withdrawal with no penalty uses the ERC-4626 withdraw path
  for:
  - what
- id: penalty-bps
  call: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: getWithdrawalPenaltyBps()(uint256)
  is: 0
  says: the withdrawal penalty is 0 bps
  for:
  - what
- id: mint-fn
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: src/vaults/IS21InstitutionalRewardVault.sol
  lines:
  - 785
  - 797
  has: return super.mint(shares, receiver);
  says: mint issues vault shares to the receiver
  for:
  - what
- id: deposit-guard
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: src/vaults/IS21InstitutionalRewardVault.sol
  lines:
  - 771
  - 783
  has: onlyWhitelistedInstitution(receiver)
  says: deposit only mints shares to a whitelisted institution
  for:
  - notes
- id: supply
  call: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: totalSupply()(uint256)
  is: 0
  says: the vault has no shares outstanding
  for:
  - evidence-3
  - what
- id: whitelisted
  call: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: getWhitelistedInstitutions()(address[])
  is: []
  says: the vault has no whitelisted institutions
  for:
  - evidence-3
  - what
- id: asset
  call: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: asset()(address)
  is: '0x3619a9103397121b6157859504637689b5c67c3a'
  says: the vault's underlying asset is the IS21 token
  for:
  - evidence-3
- id: asset-symbol
  call: '0x3619a9103397121b6157859504637689b5c67c3a'
  fn: symbol()(string)
  is: IS21
  says: the underlying token's symbol is IS21
  for:
  - evidence-3
- id: asset-bal
  call: '0x3619a9103397121b6157859504637689b5c67c3a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  is: 0
  says: the vault's IS21 balance is zero
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  is: 0
  says: the vault's ETH balance is zero
  for:
  - evidence-3
- id: paused
  call: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - notes
- id: owner
  call: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: owner()(address)
  is: '0x7fb6af40a9da2cb964ab24276c52d63001b65098'
  says: the vault owner is 0x7fb6af40a9da2cb964ab24276c52d63001b65098
  for:
  - what
- id: owner-fm
  call: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: isFundManager(address)(bool)
  args:
  - '0x7fb6af40a9da2cb964ab24276c52d63001b65098'
  is: true
  says: the owner is in the fund manager set
  for:
  - what
- id: owner-nonce
  nonce: '0x7fb6af40a9da2cb964ab24276c52d63001b65098'
  is: 166
  says: the owner's account has sent 166 transactions
  for:
  - what
- id: whitelist-guard
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: src/vaults/IS21InstitutionalRewardVault.sol
  line: 567
  has: external onlyFundManager
  says: whitelistInstitution is restricted to fund managers
  for:
  - what
- id: whitelist-fn
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: src/vaults/IS21InstitutionalRewardVault.sol
  lines:
  - 565
  - 571
  has: sWhitelistedInstitutions.add(institution)
  says: whitelistInstitution adds the institution to the whitelisted set
  for:
  - what
- id: nonce-check
  call: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  fn: nonces(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: 0
  says: a holder's permit nonce starts at zero
  for:
  - notes
- id: team
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: src/vaults/IS21InstitutionalRewardVault.sol
  line: 16
  has: '@author InterShare Team'
  says: the verified source names InterShare Team as the author
  for:
  - project
- id: token-name
  source: '0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b'
  file: src/vaults/IS21InstitutionalRewardVault.sol
  line: 291
  has: ERC20("Institutional Staked InterShare21", "isIS21")
  says: the share token is named Institutional Staked InterShare21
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
- who: r-29af4f03, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IS21InstitutionalRewardVault at 0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b: standalone ERC-4626
    vault (17,092 bytes, non-proxy, no upgrade selectors) whose share token inherits OpenZeppelin ERC20Permit. permit
    recovers the signer with ECDSA/ecrecover and requires it to equal the holder; no ERC-1271 selector exists and
    the recovery forwards all gas. A valid permit succeeds at the block and an invalid one reverts ERC2612InvalidSigner.
    approve sets the caller''s own allowance directly. A holder whose account takes real code loses permit, while
    an EIP-7702 delegation keeps working and direct approve still works. LOW -> INFORMATIONAL PQ-19, liveness. totalSupply
    is 0, no institutions are whitelisted, the vault holds no IS21 or ETH and is not paused; owner 0x7fb6...5098
    is a fund manager with nonce 166 and an EIP-7702 delegation who can whitelist an institution. Project intershare
    is named in the verified source. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires equality with the holder, approve sets the caller's allowance directly, no ERC-1271 selector exists, and supply/whitelist/owner facts match the node."
  claims: "1759790df82cbe3968fd98ea9b318b4e5df2eed4c42c43be4e7d6f268336e75e"
related: []
---

## What happens

This ERC-4626 vault mints isIS21 shares; a holder can let a spender redeem its shares by an ECDSA permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation still works. No shares exist and no whitelisted institutions; a fund manager can whitelist one.

## Evidence

- [permit](https://etherscan.io/address/0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b#code) sets the caller's own allowance without a signature.
- The [vault](https://etherscan.io/address/0x29af4f036a66a0b37a8b5c1cf6ae984d070bf35b) has no shares outstanding, no whitelisted institutions and holds no IS21 or ETH.

## Reviewer notes

### Mechanism

IS21InstitutionalRewardVault is an ERC-4626 vault for IS21 whose share token is isIS21; it inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 44-67) builds the EIP-712 digest, calls ECDSA.recover on line 61 and requires the recovered address to equal owner on lines 62-64 before setting the allowance. ECDSA.recover calls ecrecover directly (ECDSA.sol line 148) and treats a zero address as an invalid signature (lines 149-150), reverting in _throwError (line 173); neither ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns no address for an account with real code, so permit reverts for such a holder; a 7702 delegation still recovers. approve (ERC20.sol lines 126-130) sets the caller's own allowance directly; a spender with allowance can withdraw or redeem the holder's shares (ERC4626.sol lines 263-265, through the vault's _withdraw at lines 997-1002 with a 0 bps penalty). At block 26,438,999 totalSupply is 0, no institution is whitelisted, the vault holds 0 IS21 and 0 ETH and is not paused. Its owner is a fund manager with nonce 166, and whitelistInstitution (onlyFundManager, lines 565-571) can whitelist an institution that deposit (lines 771-783) accepts, so the dormant path can reopen.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code, and permit calls only ECDSA.recover; no branch asks the holder's account.
- Ruled out: Another signed function: no function in the verified source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: Fixed gas: ECDSA calls ecrecover directly with no gas cap (ECDSA.sol line 148), so this is not a fixed-gas break.
- Ruled out: Later re-check: permit checks and uses the signature in the same call, so this is a notice, not a later re-check.
- Ruled out: Closed path: permit is public, a holder's nonce starts at 0 and the vault is not paused.
- Ruled out: Unused implementation: EIP-1967 implementation and beacon slots are empty and the code has no upgradeTo or upgradeToAndCall selector; this address is the vault itself.
- Ruled out: In use here: totalSupply is 0, no institution is whitelisted and the vault holds no IS21 or ETH; its owner is a fund manager with 166 transactions and can whitelist an institution, so the path can reopen; the card states the dormancy.
- Ruled out: Rated issue: permit is checked in the same call that uses it and approve does the same act directly, so this is a migration notice.
- Ruled out: Funds: the vault holds no IS21 and no ETH at the block.
- Ruled out: Copies: the row lists no other address running this code.
- Ruled out: Dossier leads: the dossier records no scan, signers, use or dependent leads for this row; the state was read at the block through the gateway.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
