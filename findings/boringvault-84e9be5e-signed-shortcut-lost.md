---
id: boringvault-84e9be5e-signed-shortcut-lost
format: 2
title: Royco USDC Vault permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only signed approvals; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e#code
  copies: 5
  family: 500561ea7c7f504d08491dfb6e4d7acb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit requires the address ecrecover returns to be non-zero and to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit's other guard is the deadline the caller passes
  for:
  - notes
- id: zero-recovery
  call: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNER
  says: a permit whose signature recovers zero reverts with INVALID_SIGNER
  for:
  - justification
  - what
- id: approve
  source: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a direct approve succeeds
  for:
  - justification
  - what
- id: name
  call: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  fn: name()(string)
  is: Royco USDC Vault
  says: the share token's name is Royco USDC Vault
  for:
  - what
- id: supply
  call: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: supply-deploy
  call: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  fn: totalSupply()(uint256)
  at: 22128013
  is: '0'
  says: no shares existed at the deployment block 22,128,013
  for:
  - notes
- id: deployed
  code: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  at: 22128012
  is: empty
  says: the vault had no code at block 22,128,012, so it was deployed at block 22,128,013
  for:
  - notes
- id: teller-hook
  call: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  fn: hook()(address)
  is: '0xe35e41A19dD25A82feea6c17b8AB281BBcBaAa03'
  says: the vault's before-transfer hook is 0xe35e…aa03
  for:
  - what
- id: teller-vault
  call: '0xe35e41a19dd25a82feea6c17b8ab281bbcbaaa03'
  fn: vault()(address)
  is: '0x84e9Be5e21872fBB69FF591f1A055448dc6D6b8e'
  says: that teller serves this vault
  for:
  - notes
- id: enter-role
  call: '0x9a2663c229ecac80bc5d7fc9fd65144275dadeb2'
  fn: getRolesWithCapability(address,bytes4)(bytes32)
  args:
  - '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  - '0x39d6ba32'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: only role 2 may call the vault's enter, which mints shares
  for:
  - what
- id: teller-role
  call: '0x9a2663c229ecac80bc5d7fc9fd65144275dadeb2'
  fn: doesUserHaveRole(address,uint8)(bool)
  args:
  - '0xe35e41A19dD25A82feea6c17b8AB281BBcBaAa03'
  - '2'
  is: 'true'
  says: the teller holds role 2
  for:
  - what
- id: deposit-public
  call: '0x9a2663c229ecac80bc5d7fc9fd65144275dadeb2'
  fn: isCapabilityPublic(address,bytes4)(bool)
  args:
  - '0xe35e41A19dD25A82feea6c17b8AB281BBcBaAa03'
  - '0x0efe6a8b'
  is: 'true'
  says: anyone may call the teller's deposit(address,uint256,uint256)
  for:
  - what
- id: teller-paused
  call: '0xe35e41a19dd25a82feea6c17b8ab281bbcbaaa03'
  fn: isPaused()(bool)
  is: 'false'
  says: the teller is not paused
  for:
  - what
- id: usdc-accepted
  call: '0xe35e41a19dd25a82feea6c17b8ab281bbcbaaa03'
  fn: assetData(address)(bool,bool,uint16)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is:
  - true
  - true
  - 0
  says: the teller accepts USDC deposits
  for:
  - what
- id: deposit-call
  call: '0xe35e41a19dd25a82feea6c17b8ab281bbcbaaa03'
  fn: deposit(address,uint256,uint256)(uint256)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - '1000000'
  - '0'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: TRANSFER_FROM_FAILED
  says: a deposit of 1 USDC from an account that gave no allowance fails only at the USDC transfer
  for:
  - what
- id: vault-owner
  call: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the vault's owner is the zero address; its authority grants the roles
  for:
  - notes
- id: authority
  call: '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  fn: authority()(address)
  is: '0x9A2663C229EcAc80bc5D7fC9Fd65144275dadeb2'
  says: the vault's authority is 0x9a26…deb2
  for:
  - notes
- id: authority-owner
  call: '0x9a2663c229ecac80bc5d7fc9fd65144275dadeb2'
  fn: owner()(address)
  is: '0xf8553c8552f906C19286F21711721E206EE4909E'
  says: the authority's owner is 0xf855…909e
  for:
  - notes
- id: authority-owner-code
  code: '0xf8553c8552f906c19286f21711721e206ee4909e'
  is: empty
  says: the authority's owner is an account without code
  for:
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  is: '0'
  says: the vault holds 0 USDC
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e'
  is: '0'
  says: the vault holds 0 ETH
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
- who: r-84e9be5e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Royco USDC Vault (BoringVault): solmate permit accepts only when ecrecover returns the named
    owner, so a holder with code gets INVALID_SIGNER; approve stays open; no ERC-1271. Live but empty: totalSupply
    0 at deployment and at the block; anyone can start it with a public USDC deposit through teller 0xe35e (the
    refuter''s simulated deposit minted shares). LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. I dropped
    the author''s open question on past holders before submitting, because no answer would change the verdict.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20.sol:154 and the pinned checks establish permit's recovery requirement, surviving direct approve and a live path; no duplicate is filed."
  claims: "b90989aa636d7bdcffcc4fb924ef218ff214c728a96f768c3d64f4fa42cc24cf"
related: []
---

## What happens

Royco USDC Vault shares can be approved by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No shares exist at the block; a public USDC deposit through its teller can mint them.

## Evidence

- [permit](https://etherscan.io/address/0x84e9be5e21872fbb69ff591f1a055448dc6d6b8e#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The vault's share token is solmate ERC20; BoringVault and BoringChef override transfer and transferFrom but not permit or approve. permit (lines 116-160) checks the caller's deadline (line 125), builds the EIP-712 digest with the owner's nonce, recovers it with ecrecover and requires the recovered address to be non-zero and equal to owner (line 154) before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so permit reverts with INVALID_SIGNER, the same revert a call with an empty signature gets at the block. approve (lines 68-74) sets the caller's allowance with no signature; a direct call returns true at the block. Neither has requiresAuth, so the vault's authority cannot switch them off; there is no ERC-1271 branch. State at block 26,438,999: totalSupply is 0, as it was at the deployment block 22,128,013, so no holder has anything to approve yet. The path is live, not closed: the before-transfer hook is the teller 0xe35e…aa03, whose vault() is this address; the authority gives role 2, the only role that may call enter, to the teller; the teller's deposit is a public capability, the teller is not paused and accepts USDC, and a deposit from an account without allowance gets past those checks and fails only at the USDC transfer (TRANSFER_FROM_FAILED). The vault holds 0 USDC and 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 116-160).
- Ruled out: a closed path: permit and approve carry no requiresAuth, flag or pause; their only guards are the caller's deadline and the signature (lines 125, 154).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and no party holds a signature the vault checks later; nothing breaks with nobody migrating.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL; owner() is the zero address, and the authority 0x9a26…deb2 (owner 0xf855…909e, an account without code) grants roles.
- Ruled out: the teller's own signed deposit (depositWithPermit) runs at the teller 0xe35e…aa03 and checks the deposit asset's permit, not this vault's; it is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
