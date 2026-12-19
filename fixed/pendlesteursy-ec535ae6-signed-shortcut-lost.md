---
id: pendlesteursy-ec535ae6-signed-shortcut-lost
format: 2
title: SY-stEUR holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec535ae692f414c45cc4e2610d66ffd1cbddb02b'
  name: PendleStEURSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1#code
  proxy_of: '0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell SY-stEUR holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: impl
  storage: '0xec535ae692f414c45cc4e2610d66ffd1cbddb02b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  says: the proxy runs the PendleStEURSY implementation
  for:
  - what
- id: symbol
  call: '0xec535ae692f414c45cc4e2610d66ffd1cbddb02b'
  fn: name()(string)
  is: SY Staked EURA
  says: the token at this address is SY Staked EURA
  for:
  - what
- id: team
  source: '0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  file: PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: the verified source names Pendle as the token's author
  for:
  - action
  - project
  - what
- id: permit-recover
  source: '0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  file: PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  file: PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  file: PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the allowance of the holder named in the call
  for:
  - what
- id: approve-fn
  source: '0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  file: PendleERC20Upg.sol
  line: 144
  has: function approve(address spender, uint256 amount)
  says: approve takes a spender and an amount, and no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  file: PendleERC20Upg.sol
  lines:
  - 145
  - 146
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-from-code
  call: '0xec535ae692f414c45cc4e2610d66ffd1cbddb02b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  - '1'
  from: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  is: true
  says: an account with real code sets its own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: delegated
  code: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: delegation
  says: the signer of the accepted test permit holds an EIP-7702 delegation at the block
  for:
  - what
- id: permit-live
  call: '0xec535ae692f414c45cc4e2610d66ffd1cbddb02b'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c3dc458d7c7408a0f32d1257541eaba314d62e4562b749555c68982f8728b74fb6d4a9024c04199924fa6bc7876b3a7bd47fe0b15c7a073ee44b0635dc7341611'
  is: 0x
  says: a permit signed by a 7702-delegated key is accepted in a call at the block
  for:
  - what
- id: permit-other
  call: '0xec535ae692f414c45cc4e2610d66ffd1cbddb02b'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c9df0031ce26dd38e89edbd032c9b89086d2dafea4982bb780cd2f25abc987c7f3537e80679b10afb1d5de6c6b834c1e60e00b47bf8c5b4acbe196d3d74448248'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same permit signed by another key is refused
  for:
  - what
- id: no-1271
  selector: '0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: deposit-pull
  source: '0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  file: SYBaseUpg.sol
  line: 55
  has: _transferIn(tokenIn, msg.sender, amountTokenToDeposit);
  says: deposit takes the depositor's tokens
  for:
  - whose
- id: deposit-mint
  source: '0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1'
  file: SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the receiver the depositor names
  for:
  - whose
- id: supply
  call: '0xec535ae692f414c45cc4e2610d66ffd1cbddb02b'
  fn: totalSupply()(uint256)
  is: '24306593767797302395'
  says: 24.31 SY-stEUR exist at the block
  for:
  - whose
- id: backing
  call: '0x004626a008b1acdc4c74ab51644093b155e59a23'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec535ae692f414c45cc4e2610d66ffd1cbddb02b'
  is: '24306593767797302395'
  says: the contract holds the stEUR that backs the shares
  for:
  - whose
- id: owner-balance
  call: '0xec535ae692f414c45cc4e2610d66ffd1cbddb02b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  is: '0'
  says: the owner holds none of the supply
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ec535ae6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: the proxy in use runs an ECDSA-only permit or delegateBySig with
    no ERC-1271 path; direct approve or delegate open. The refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b112fd58aee42e9a14c43da0daf36fca92e4592482becfa2fd172e01045d1971"
related: []
---

## What happens

Pendle's SY Staked EURA token lets a holder set an allowance with an ECDSA-signed permit or a direct approve call. Permit is open at the block: a valid signature is accepted. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1#code) recovers the signer with ECDSA and requires it to be the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x183e6dd6a2958d07ec29fc73ac2d226f8d8cc8b1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running PendleStEURSY. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, recovers the signer of the EIP-712 permit with ECDSA.recover (line 51), requires it to equal the owner argument (line 52) and sets that owner's allowance (line 54). approve (PendleERC20Upg.sol, lines 144-147) sets the caller's own allowance. The recovery uses the ecrecover builtin, which forwards all gas. Under EIP-8151 the recovery returns no address for an account with real code, so its permits revert; an EIP-7702-delegated account still recovers, as a permit signed by such a key at the block shows. Shares are minted to depositors for the tokens they deposit (SYBaseUpg.sol, lines 55-60), and the stEUR the contract holds equals the share supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch (lines 36-55).
- Ruled out: a pause closing permit: paused() is false at the block, and permit and _approve do not check the pause.
- Ruled out: another signed function: the only recovery in the contract sources is permit's ECDSA.recover call.
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin (ECDSA.sol, line 139), which forwards all remaining gas.
- Ruled out: an unused address: the share supply at this address is 24.31 SY-stEUR at the block, and the code hashes match the dossier's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
