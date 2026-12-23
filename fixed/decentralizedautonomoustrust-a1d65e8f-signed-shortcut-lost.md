---
id: decentralizedautonomoustrust-a1d65e8f-signed-shortcut-lost
format: 2
title: DXD holders whose accounts take real code lose the signed permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops, and only for a holder that moves its account to real code; a direct
  approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  name: DecentralizedAutonomousTrust
  code: verified
  code_url: https://etherscan.io/address/0x5f02025204ef6341198cc7276368c5d694e18716#code
  proxy_of: '0x5f02025204ef6341198cc7276368c5d694e18716'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4942fbdc53b295563d59af51e6ddedceba5e332f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: proxy-code
  code: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  is: contract
  bytes: 1563
  says: the address runs 1,563 bytes of proxy code
  for:
  - evidence-3
- id: impl-slot
  storage: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005f02025204ef6341198cc7276368c5d694e18716'
  says: the EIP-1967 implementation slot names the code that runs
  for:
  - evidence-3
- id: impl-code
  code: '0x5f02025204ef6341198cc7276368c5d694e18716'
  is: contract
  bytes: 15109
  says: the implementation runs 15,109 bytes of token code
  for:
  - evidence-3
- id: permit-sel
  selector: '0x5f02025204ef6341198cc7276368c5d694e18716'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)
  says: the code that runs has the permit entry
  for:
  - evidence-3
  - what
- id: approve-sel
  selector: '0x5f02025204ef6341198cc7276368c5d694e18716'
  fn: approve(address,uint256)
  says: the code that runs has a direct approve entry
  for:
  - evidence-3
  - what
- id: permit-recover
  source: '0x5f02025204ef6341198cc7276368c5d694e18716'
  file: contracts/DecentralizedAutonomousTrust.sol
  line: 853
  has: require(holder == ecrecover(digest, v, r, s), 'DAT/invalid-permit');
  says: permit recovers the signer with ecrecover and requires it to equal the holder argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x5f02025204ef6341198cc7276368c5d694e18716'
  file: contracts/DecentralizedAutonomousTrust.sol
  lines:
  - 834
  - 858
  has: _approve(holder, spender, wad);
  says: permit writes the allowance of the holder named in the call
  for:
  - notes
- id: approve-body
  source: '0x5f02025204ef6341198cc7276368c5d694e18716'
  file: contracts/token/ERC20/ERC20.sol
  lines:
  - 83
  - 86
  has: _approve(_msgSender(), spender, amount);
  says: approve writes the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-guard
  source: '0x5f02025204ef6341198cc7276368c5d694e18716'
  file: contracts/DecentralizedAutonomousTrust.sol
  line: 224
  has: require(state != STATE_INIT || _from == beneficiary, 'ONLY_BENEFICIARY_DURING_INIT');
  says: transfers are held to the beneficiary only while the token is in its initial state
  for:
  - notes
- id: no-1271
  bytecode: '0x5f02025204ef6341198cc7276368c5d694e18716'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x5f02025204ef6341198cc7276368c5d694e18716'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: ec-gas
  bytecode: '0x5f02025204ef6341198cc7276368c5d694e18716'
  has: 90855afa
  says: the ecrecover call is given all remaining gas, not a fixed amount
  for:
  - notes
- id: permit-ok
  call: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 1894969479
  - true
  - 28
  - '0xa89214870b0af9e59e7a087958e41cde29640e4253cab6ab441d0ed1656dd96e'
  - '0x627490f372787d0845509f0e6c5d0edcbd67055cc90c3abaec073ebeb5f359cc'
  from: '0x00000000000000000000000000000000000000a1'
  is: 0x
  says: a valid permit signature for its holder passes through the proxy
  for:
  - evidence-1
- id: permit-wrong-holder
  call: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 1894969479
  - true
  - 28
  - '0xa89214870b0af9e59e7a087958e41cde29640e4253cab6ab441d0ed1656dd96e'
  - '0x627490f372787d0845509f0e6c5d0edcbd67055cc90c3abaec073ebeb5f359cc'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: DAT/invalid-permit
  says: the same signature under another holder is refused by the contract
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: an account approves a spender by a direct call, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: approve-code
  call: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0xcA11bde05977b3631167028862bE2a173976CA11'
  is: true
  says: a caller with real code approves by the same direct call
  for:
  - action
  - evidence-2
  - what
- id: nonce
  call: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  fn: nonces(address)(uint256)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0
  says: the signature used above carries the holder's current permit nonce
  for:
  - notes
- id: state
  call: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the token answers 1 for its state: the run state, not initial, closed or cancelled'
  data: '0xc19d93fb'
  for:
  - what
- id: supply
  call: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  fn: totalSupply()(uint256)
  is: '148976876073926853519914'
  says: the token's whole supply at the block
  for:
  - what
- id: name
  call: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  fn: name()(string)
  is: DXdao
  says: the token behind the proxy is named DXdao
  for:
  - what
- id: symbol
  call: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  fn: symbol()(string)
  is: DXD
  says: the token's symbol is DXD
  for:
  - what
- id: proxy-balance
  call: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  is: 0
  says: the address holds none of the token itself
  for:
  - notes
- id: whitelist
  call: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  fn: whitelist()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no transfer whitelist is set at the block
  for:
  - notes
- id: admin-slot
  storage: '0xa1d65e8fb6e87b60feccbc582f7f97804b725521'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004942fbdc53b295563d59af51e6ddedceba5e332f'
  says: the proxy's EIP-1967 admin slot names the account that can upgrade it
  for:
  - notes
- id: admin-code
  code: '0x4942fbdc53b295563d59af51e6ddedceba5e332f'
  is: contract
  bytes: 171
  says: the proxy admin is a contract, so an upgrade goes through its own logic
  for:
  - notes
- id: impl-supply
  call: '0x5f02025204ef6341198cc7276368c5d694e18716'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation's own token has issued no supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a1d65e8f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DXD proxy 0xa1d65e8f (EIP-1967 to the verified DecentralizedAutonomousTrust, admin a 6-of-N Safe):
    permit recovers with ecrecover over the EIP-712 digest and requires the recovered address to equal the named
    holder, then approves from that holder; approve is the direct path and works from a code-bearing caller, and
    neither ERC-1271 selector is in the code. Kept PQ-19, INFORMATIONAL: a holder whose account takes real code
    loses only the signed shortcut, nothing is locked. Fix: call approve directly after migrating. Correction: the
    row''s 148,976.876 DXD is the token''s issued supply, not a balance; the proxy holds none, and the card says
    so. Open question: whether permit was ever used; the card stays a candidate. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the proxy's implementation and admin slots, permit's source line and the comparison with the holder, a permit accepted for its holder and refused under another, a direct approve from a code-bearing caller, the all-gas recovery, both ERC-1271 selectors absent, the token name, symbol and supply, and the zero balance of the proxy. PQ-19 INFORMATIONAL follows: only the signed shortcut is lost, by the holder's own migration."
  claims: "010ce8ffea30e007c4af4fe28283a3dfdd783a18198c8ef5f76114f6813adc5c"
related: []
---

## What happens

The DXdao token (DXD) lets a holder set an allowance with an off-chain signature (permit) or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works. The token is in its run state, with about 148,977 DXD issued.

## Evidence

- [permit](https://etherscan.io/address/0x5f02025204ef6341198cc7276368c5d694e18716#code) recovers the signer with ECDSA and requires it to equal the holder; a valid signature passes and another holder's is refused.
- [approve](https://etherscan.io/address/0x5f02025204ef6341198cc7276368c5d694e18716#code) sets the caller's own allowance with no signature; a direct approve call succeeds at the block, also from a caller with code.
- [The proxy](https://etherscan.io/address/0xa1d65e8fb6e87b60feccbc582f7f97804b725521#code) is 1,563 bytes and runs 0x5f02025204ef6341198cc7276368c5d694e18716, whose code carries permit and approve.

## Reviewer notes

### Mechanism

permit (DecentralizedAutonomousTrust.sol, lines 834-858) builds the digest from DOMAIN_SEPARATOR, PERMIT_TYPEHASH, holder, spender, nonce, expiry and allowed, recovers the signer with ecrecover and requires it to equal holder (line 853), then writes _approve(holder, spender, wad) (line 857). The precompile is given all remaining gas (GAS STATICCALL at code offset 0x218f). approve (ERC20.sol, lines 83-86) writes _approve(msg.sender, spender, amount) with no signature. Neither ERC-1271 selector is in the runtime code and permit never asks the holder's account, so under EIP-8151 a holder with real code cannot sign here: the recovery returns no address and the require fails; an EIP-7702 delegation still recovers. The proxy 0xa1d65e8f delegates to 0x5f020252 (EIP-1967 slot) and holds the live token: DXdao, DXD, supply 148,976.876, state 1 (run), no whitelist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-aware path for holders with real code: neither isValidSignature selector is in the runtime code, and permit compares the recovered address only with the holder argument.
- Ruled out: a fixed or capped gas amount on the recovery: the one ecrecover call is given all remaining gas (90855afa: SWAP1 DUP6 GAS STATICCALL), so this is not a gas finding.
- Ruled out: a signature another party already acted on and this contract re-checks later: permit uses the recovered address in the same call to write the allowance, so this is a notice, not a re-check.
- Ruled out: a state or whitelist that closes the path: permit has no state guard, state() is 1 (run) and whitelist() is zero, so an allowance can be set and used; the initial-state transfer guard on line 224 does not apply.
- Ruled out: a holding of 148,976.876 DXD at this address: that figure is the token's total supply; balanceOf at the address is 0.
- Ruled out: an implementation used alone: the implementation's own total supply is 0, while the token's name, symbol, supply and state answer through the proxy, the address in use here.
- Ruled out: an upgrade that would change the notice: the admin slot holds a contract that can call upgradeTo, but a fix asking a holder's account through ERC-1271 would not change what the holder must do.
- Ruled out: another signed function: the source has one ecrecover, inside permit.
- Ruled out: a sender-gas-limits issue: the study's record holds no replay of a transaction of this contract.
- Ruled out: a second address running this code: the row records one copy, this proxy.

### Questions

- Whether permit has been used on this token, and by which holders, is not read here: permit and approve emit the same Approval event, and log ranges wider than 2,000 blocks were refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
