---
id: stusr-55f0c483-signed-shortcut-lost
format: 2
title: StUSR holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55f0c483896cb2006b214698816a4c1c1d5da2ef'
  name: StUSR
  code: verified
  code_url: https://etherscan.io/address/0x6c2a686e7fab6842d7e1f2c9d88252498a77118d#code
  proxy_of: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  copies: 5
  family: 8bb46728dbdb14f5f506e7ae4972186c
  upgradeable: 'yes'
  admin: '0x727e7b0c54d1ce4336fb7843eac9af32dc50e647'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to set allowances with a direct approve call; permit stops working
  for them.
evidence_level: source
checks:
- id: rebasing
  source: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  file: contracts/ERC20RebasingUpgradeable.sol
  lines:
  - 12
  - 15
  has: This contract is an ERC20-like token that uses a rebasing mechanism.
  says: the token is an ERC-20-like token with a rebasing mechanism
  for:
  - what
- id: permit-ecdsa
  source: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  file: contracts/ERC20RebasingPermitUpgradeable.sol
  line: 68
  has: address signer = ECDSA.recover(hash, _v, _r, _s);
  says: permit recovers the signer from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  file: contracts/ERC20RebasingPermitUpgradeable.sol
  lines:
  - 69
  - 71
  has: revert ERC2612InvalidSigner(signer, _owner);
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - what
- id: permit-sets
  source: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  file: contracts/ERC20RebasingPermitUpgradeable.sol
  line: 73
  has: _approve(_owner, _spender, _value);
  says: permit then sets that owner's allowance for the spender
  for:
  - what
- id: approve-direct
  source: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  file: contracts/ERC20RebasingUpgradeable.sol
  lines:
  - 190
  - 193
  has: address owner = _msgSender(); _approve(owner, _spender, _underlyingTokenAmount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has the permit function
  for:
  - what
- id: approve-sel
  selector: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  fn: approve(address,uint256)
  says: the implementation's code has a direct approve
  for:
  - what
- id: no-1271
  bytecode: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent too
  for:
  - evidence-3
  - what
- id: permit-live
  call: '0x55f0c483896cb2006b214698816a4c1c1d5da2ef'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a permit call at the proxy runs the ECDSA check and reverts ECDSAInvalidSignature
  for:
  - what
- id: approve-works
  call: '0x55f0c483896cb2006b214698816a4c1c1d5da2ef'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000003'
  is: true
  says: a direct approve from an ordinary account succeeds at the proxy
  for:
  - notes
- id: no-pause
  call: '0x55f0c483896cb2006b214698816a4c1c1d5da2ef'
  fn: paused()(bool)
  reverts: true
  says: the proxy has no pause function to gate permit
  for:
  - what
- id: name
  call: '0x55f0c483896cb2006b214698816a4c1c1d5da2ef'
  fn: name()(string)
  is: TEST_V2 Staked USR
  says: the proxy answers a name, so the token is set up at this address
  for:
  - what
- id: supply
  call: '0x55f0c483896cb2006b214698816a4c1c1d5da2ef'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's supply reads zero at the block
  for:
  - what
- id: shares
  call: '0x55f0c483896cb2006b214698816a4c1c1d5da2ef'
  fn: totalShares()(uint256)
  is: 1511195689944041820011195689944041818499000
  says: shares were minted here, so the token was used at this address
  for:
  - notes
- id: impl-size
  code: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  is: contract
  bytes: 10724
  says: the implementation's runtime code is 10,724 bytes
  for:
  - what
- id: live-impl-size
  code: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  is: contract
  bytes: 10724
  says: the live Staked USR implementation's runtime code is the same 10,724 bytes
  for:
  - notes
- id: parents-stusr
  source: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  file: contracts/StUSR.sol
  line: 11
  has: contract StUSR is ERC20RebasingPermitUpgradeable, IStUSR {
  says: StUSR inherits only the rebasing permit token, not a pausable or ownable base
  for:
  - notes
- id: parents-permit
  source: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  file: contracts/ERC20RebasingPermitUpgradeable.sol
  line: 21
  has: abstract contract ERC20RebasingPermitUpgradeable is Initializable, ERC20RebasingUpgradeable, IERC20Permit,
    EIP712Upgradeable, NoncesUpgradeable {
  says: the permit base inherits Initializable, the rebasing token, IERC20Permit, EIP712 and Nonces only
  for:
  - notes
- id: deadline-guard
  source: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  file: contracts/ERC20RebasingPermitUpgradeable.sol
  lines:
  - 60
  - 62
  has: if (block.timestamp > _deadline) { revert ERC2612ExpiredSignature(_deadline); }
  says: permit's only guard before the signature check is the deadline
  for:
  - notes
- id: deposit-with-permit
  source: '0x6c2a686e7fab6842d7e1f2c9d88252498a77118d'
  file: contracts/StUSR.sol
  lines:
  - 52
  - 57
  has: try usrPermit.permit(msg.sender, address(this), _usrAmount, _deadline, _v, _r, _s) {} catch {}
  says: depositWithPermit sends the caller's signature to the underlying token in a try/catch
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-55f0c483, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StUSR test deployment (on-chain name TEST_V2 Staked USR, symbol stUSR_TEST_V2, underlying TEST_V2
    Resolv USD), an upgradeable proxy of 0x6c2a686e: permit recovers with ECDSA and requires the owner named in
    the call, neither ERC-1271 selector is present, and a direct approve returns true at the proxy, so only a holder
    whose account takes real code loses the signed path. The token is initialized (totalShares 1.511e42) with totalSupply
    0 and 0 calls in 90 days; the card discloses the TEST_V2 name and zero supply in its What, so the title''s StUSR
    holders is the wording to watch. The refuter agreed and confirmed the card claims no live-proxy state: the live
    Staked USR proxy 0x6c8984bc is a different address (name Staked USR, supply 2,052,824.488, implementation 0xba160073)
    and both implementations share code hash b2c33376. The delegation clause rests on the study''s published rule,
    not a re-run. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner named in the call, neither ERC-1271 selector is present, and a direct approve from a code-bearing caller returns true at the proxy."
  claims: "5e332d89438c93b692ebe79a8c9d45fadcec74ddacfc117429747c2188b1da31"
related: []
---

## What happens

StUSR is a rebasing ERC-20 token whose permit lets a holder approve a spender with an ECDSA signature, beside a direct approve. A holder whose account takes real code loses permit, and an EIP-7702 delegation keeps working. Its name reads TEST_V2 Staked USR; its supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0x6c2a686e7fab6842d7e1f2c9d88252498a77118d#code) recovers the signer with ECDSA and requires it to be the owner named in the call.
- [approve](https://etherscan.io/address/0x6c2a686e7fab6842d7e1f2c9d88252498a77118d#code) sets the caller's own allowance without a signature.
- [The code](https://etherscan.io/address/0x6c2a686e7fab6842d7e1f2c9d88252498a77118d#code) holds no ERC-1271 selector, so a holder with real code is never asked through its account.

## Reviewer notes

### Mechanism

permit (ERC20RebasingPermitUpgradeable.sol, lines 51-74) hashes the EIP-712 struct of owner, spender, value, nonce and deadline (line 64), recovers the signer with ECDSA.recover (line 68) and reverts ERC2612InvalidSigner unless the recovered address is the _owner argument (lines 69-71), then writes _allowances[_owner][_spender] (line 73; ERC20RebasingUpgradeable.sol lines 346-358). Nothing asks the owner's account: neither isValidSignature selector is in the implementation's 10,724-byte runtime code. approve (ERC20RebasingUpgradeable.sol, lines 190-194) writes the caller's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts ECDSAInvalidSignature for that holder, while an EIP-7702 delegation still recovers. The proxy delegates to the implementation through the EIP-1967 slot, and a permit call at the proxy runs this ECDSA check and reverts ECDSAInvalidSignature on a zero signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: neither isValidSignature selector (final 1626ba7e, legacy 20c13b0b) nor the shifted form is in the implementation's code, and the source of permit has no code branch.
- Ruled out: a pause or owner gate on permit: the proxy answers no paused() (the call reverts), StUSR and its permit base inherit only Initializable, the rebasing token, IERC20Permit, EIP712 and Nonces (no Pausable or Ownable), and permit's own guard is the deadline (lines 60-62).
- Ruled out: another signed function left out of this card: the implementation's source recovers a signature only in permit (ECDSA.recover, line 68); depositWithPermit (StUSR.sol, lines 52-57) passes the caller's permit signature to the underlying USR token inside a try/catch, so the check that can fail there is that token's, not this address's.
- Ruled out: an uninitialised or never-used deployment: the proxy answers name() 'TEST_V2 Staked USR' and totalShares() 1.5e42, so the token was set up and used at this address; the live Staked USR proxy 0x6c8984bc7dbbedaf4f6b2fd766f16ebb7d10aab4 runs an implementation whose runtime code is the same 10,724 bytes, and this address's own supply reads zero, which decides neither the finding nor its rating.
- Ruled out: a replay: the dossier lists no replay of this family, so the finding rests on the source and the calls read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
