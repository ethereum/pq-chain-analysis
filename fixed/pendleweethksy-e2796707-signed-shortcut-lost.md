---
id: pendleweethksy-e2796707-signed-shortcut-lost
format: 2
title: SY-weETHk permit approvals stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost for such a holder; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2796707590384430d887f15bdf97c660d95894a'
  name: PendleWEEthkSY
  code: verified
  code_url: https://etherscan.io/address/0x0fa609622a8be8534678e7e8caf92bde06a21a77#code
  proxy_of: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with the direct approve call, not a permit signature, before moving the account to real
  code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xe2796707590384430d887f15bdf97c660d95894a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000fa609622a8be8534678e7e8caf92bde06a21a77'
  says: the proxy's EIP-1967 implementation slot names the PendleWEEthkSY implementation
  for:
  - evidence-1
- id: symbol
  call: '0xe2796707590384430d887f15bdf97c660d95894a'
  fn: symbol()(string)
  is: SY-weETHk
  says: the token's symbol is SY-weETHk
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  fn: approve(address,uint256)
  says: the implementation code has the direct approve selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 36
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approves
  source: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: ecrecover
  source: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: ecrecover-zero
  source: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery is treated as an invalid signature
  for:
  - justification
  - what
- id: approve-body
  source: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 147
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: redeem-burn
  source: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 81
  has: _burn(msg.sender, amountSharesToRedeem);
  says: redeem burns the holder's SY shares
  for:
  - evidence-3
- id: redeem-out
  source: '0x0fa609622a8be8534678e7e8caf92bde06a21a77'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/PendleERC20SYUpg.sol
  line: 31
  has: _transferOut(yieldToken, receiver, amountSharesToRedeem);
  says: redeem transfers the yield token to the receiver
  for:
  - evidence-3
- id: permit-ok
  call: '0xe2796707590384430d887f15bdf97c660d95894a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '28'
  - '0x5183ce5008a4307e261f4c08d9a9d083c142ed1fb9894fc23e9a2d4f089c236c'
  - '0x379da75a8b644c05386e19d7336a95629c783596fd9031c482e994e706f16495'
  is: []
  says: a valid permit signature by the holder's key executes at this address
  for:
  - justification
  - what
- id: permit-wrong-owner
  call: '0xe2796707590384430d887f15bdf97c660d95894a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '28'
  - '0x5183ce5008a4307e261f4c08d9a9d083c142ed1fb9894fc23e9a2d4f089c236c'
  - '0x379da75a8b644c05386e19d7336a95629c783596fd9031c482e994e706f16495'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature is refused for another owner
  for:
  - evidence-1
  - justification
  - what
- id: stub-same
  call: '0xe2796707590384430d887f15bdf97c660d95894a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '28'
  - '0x5183ce5008a4307e261f4c08d9a9d083c142ed1fb9894fc23e9a2d4f089c236c'
  - '0x379da75a8b644c05386e19d7336a95629c783596fd9031c482e994e706f16495'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with code at the owner that answers the ERC-1271 magic value is refused the same way
  for:
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xe2796707590384430d887f15bdf97c660d95894a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a holder's direct approve call succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xe2796707590384430d887f15bdf97c660d95894a'
  fn: totalSupply()(uint256)
  is: 977088172071693011
  says: the token has a nonzero supply at this address
  for:
  - evidence-3
  - what
- id: not-paused
  call: '0xe2796707590384430d887f15bdf97c660d95894a'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: yield-token
  call: '0xe2796707590384430d887f15bdf97c660d95894a'
  fn: yieldToken()(address)
  is: '0x7223442cad8e9cA474fC40109ab981608F8c4273'
  says: the yield token is weETHk
  for:
  - evidence-3
- id: yield-symbol
  call: '0x7223442cad8e9ca474fc40109ab981608f8c4273'
  fn: symbol()(string)
  is: weETHk
  says: the yield token's symbol is weETHk
  for:
  - evidence-3
- id: backing
  call: '0x7223442cad8e9ca474fc40109ab981608f8c4273'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe2796707590384430d887f15bdf97c660d95894a'
  is: 977088172071693011
  says: the proxy holds the weETHk matching its SY supply
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-e2796707, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: live SY-weETHk proxy (PendleWEEthkSY implementation 0x0fa60962) permit
    recovers with ECDSA and requires signer == owner with no ERC-1271 path; direct approve open; supply 977088172071693011
    with matching weETHk backing, unpaused'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the live proxy delegates to PendleWEEthkSY whose permit recovers with ECDSA and requires the holder with no ERC-1271 path, direct approve works, and supply and weETHk backing match the node. All 24 checks pass."
  claims: "1a8e6d334123e169aa0b88ad898c0192b19b18ecea9eee5e4f41d12efa63282b"
related: []
---

## What happens

The SY-weETHk token's permit sets a holder's allowance from an ECDSA signature of the holder; the code has no ERC-1271 check. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. A direct approve call still works; the token is live and not paused.

## Evidence

- [permit](https://etherscan.io/address/0x0fa609622a8be8534678e7e8caf92bde06a21a77#code) recovers the signer with ECDSA and requires it to equal the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x0fa609622a8be8534678e7e8caf92bde06a21a77#code) sets the caller's own allowance without a signature.
- [This proxy](https://etherscan.io/address/0xe2796707590384430d887f15bdf97c660d95894a#code) has a nonzero SY supply and holds the weETHk that backs it.

## Reviewer notes

### Mechanism

The live proxy at 0xe2796707590384430d887f15bdf97c660d95894a delegates to 0x0fa609622a8be8534678e7e8caf92bde06a21a77 (PendleWEEthkSY), named by its EIP-1967 implementation slot. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, builds the EIP-712 digest with the holder's nonce, and recovers the signer through ECDSA.recover (line 51), which calls the ecrecover precompile (ECDSA.sol, line 139); a zero recovery is an invalid signature (lines 140-142). It requires signer == owner (line 52) and then sets the allowance (line 54). No ERC-1271 check exists in the code. approve (PendleERC20Upg.sol, lines 144-147) sets _msgSender()'s own allowance directly. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit fails for that holder while approve still works. At the block the token is not paused, totalSupply is 977,088,172,071,693,011 units, and the proxy holds the same amount of weETHk (0x7223442cad8e9cA474fC40109ab981608F8c4273).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation code, and a call with code at the owner that answers the magic value still reverts with the invalid-signature error.
- Ruled out: a fixed gas amount on the way to ecrecover: permit calls OpenZeppelin ECDSA.recover, which forwards all gas to the precompile; no capped call is present.
- Ruled out: another signed function: no function other than permit recovers a signature; the only ECDSA use is there.
- Ruled out: dormancy or an unused address: this row is the proxy itself; its implementation slot names 0x0fa609622a8be8534678e7e8caf92bde06a21a77, totalSupply is nonzero, paused() is false, and permit-ok and approve-ok succeed at the block.
- Ruled out: a signature re-checked later: permit is checked in the same call that sets the allowance, not later on a signature another party relied on.
- Ruled out: a rated gas issue beside the notice: the dossier has no replay or fixed gas, and the code forwards all gas to the recovery.
- Ruled out: an upgrade path changing the rating: the proxy is upgradeable, but a migration notice stays INFORMATIONAL whatever an upgrade could do.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
