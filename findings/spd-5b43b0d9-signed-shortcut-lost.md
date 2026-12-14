---
id: spd-5b43b0d9-signed-shortcut-lost
format: 2
title: SPD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b43b0d978de757e4087f2d3987816e36f434e27'
  name: SPD
  code: verified
  code_url: https://etherscan.io/address/0x9ae56f6a4acb065658b4dcbe728ab95129eefca9#code
  proxy_of: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  copies: 2
  family: 8c503068e5f05ffcfa1b718f49e8a3a7
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: inherits
  source: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  file: sourcify-verified/11155111/0x43566f955806ea67b92246c8D8CADdf2313fdBA9/sources/contracts/SPD.sol
  line: 18
  has: ERC20PermitUpgradeable, UUPSUpgradeable
  says: SPD inherits the OpenZeppelin permit extension
  for:
  - what
- id: permit-body
  source: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  file: sourcify-verified/11155111/0x43566f955806ea67b92246c8D8CADdf2313fdBA9/sources/contracts/vendor/openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 72
  has: function permit(
  says: permit is defined here, with no modifier on stored state
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  file: sourcify-verified/11155111/0x43566f955806ea67b92246c8D8CADdf2313fdBA9/sources/contracts/vendor/openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  file: sourcify-verified/11155111/0x43566f955806ea67b92246c8D8CADdf2313fdBA9/sources/contracts/vendor/openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  file: sourcify-verified/11155111/0x43566f955806ea67b92246c8D8CADdf2313fdBA9/sources/contracts/vendor/openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls ecrecover with all the gas
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  file: sourcify-verified/11155111/0x43566f955806ea67b92246c8D8CADdf2313fdBA9/sources/contracts/vendor/openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 152
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  fn: approve(address,uint256)
  says: the code that runs has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x5b43b0d978de757e4087f2d3987816e36f434e27'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at this address at the block
  for:
  - what
- id: symbol
  call: '0x5b43b0d978de757e4087f2d3987816e36f434e27'
  fn: symbol()(string)
  is: SPD
  says: the token's symbol at this address is SPD
  for:
  - what
- id: mint
  source: '0x9ae56f6a4acb065658b4dcbe728ab95129eefca9'
  file: sourcify-verified/11155111/0x43566f955806ea67b92246c8D8CADdf2313fdBA9/sources/contracts/SPD.sol
  lines:
  - 63
  - 65
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE) {
  says: mint creates new tokens and is open to the minter role only
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b43b0d9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SPD proxy: permit is ECDSA only, beside approve for the caller; no supply yet, one minter, not
    paused. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed after
    two reads; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the holder, no ERC-1271 (recover, match, no-1271); approve direct (approve-body); supply 0 with a mint path (supply, mint)"
  claims: "b7ad523a3e867b635ce3b100e479baf495bfdb99c897638163aae0586991ef77"
related: []
---

## What happens

The SPD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No SPD exists here yet; the minter role can mint it.

## Evidence

- [permit](https://repo.sourcify.dev/1/0x9ae56f6a4acb065658b4dcbe728ab95129eefca9) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://repo.sourcify.dev/1/0x9ae56f6a4acb065658b4dcbe728ab95129eefca9) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs SPD, which inherits ERC20PermitUpgradeable (SPD.sol, line 18). permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 66), which calls ecrecover with all the gas (ECDSA.sol, line 148), and reverts unless the recovered address is the holder (line 67) before it sets the allowance. approve (ERC20Upgradeable.sol, lines 149-152) sets the caller's own allowance with no signature; SPD does not override approve or permit. Neither permit nor approve passes through the pause or blacklist checks, which sit in _update (SPD.sol, lines 89-106) and gate transfers only. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The token's supply is zero at the block; mint (SPD.sol, lines 63-65) is open to the minter role, so balances can appear later.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code that runs, and permit has no such branch.
- Ruled out: another signed function left out of this card: no other function in the source calls ECDSA.recover or ecrecover.
- Ruled out: a guard on stored state on the signed path: permit checks only the deadline and the signer's own nonce, and has no pause or role modifier.
- Ruled out: an unused address: this is the initialized proxy users call (its symbol is SPD); its supply is zero at the block, which leaves permit callable and does not clear it.
- Ruled out: a rated issue beside the notice: the recovery forwards all gas, and the dossier lists no replay of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
