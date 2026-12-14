---
id: pendlesolvbtcbbnsyupg-d5cf704d-signed-shortcut-lost
format: 2
title: SY SolvBTC Babylon holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5cf704dc17403343965b4f9cd4d7b5e9b20cc52'
  name: PendleSolvBTCBBNSYUpg
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34#code
  proxy_of: '0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name-line
  source: '0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Solv/PendleSolvBTCBBNSYUpg.sol
  line: 8
  has: contract PendleSolvBTCBBNSYUpg is SYBaseUpg {
  says: the verified source is Pendle's SY contract
  for:
  - project
  - what
- id: recover
  source: '0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 makes return nothing for an account with real code
  for:
  - evidence-1
  - justification
- id: approve-body
  source: '0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34'
  fn: approve(address,uint256)
  says: the running code has a direct approve
  for:
  - evidence-2
- id: permit-fn
  selector: '0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has the permit function
  for:
  - notes
- id: no-1271
  bytecode: '0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: name
  call: '0xd5cf704dc17403343965b4f9cd4d7b5e9b20cc52'
  fn: name()(string)
  is: SY SolvBTC Babylon
  says: the token at this address is SY SolvBTC Babylon
  for:
  - what
- id: supply
  call: '0xd5cf704dc17403343965b4f9cd4d7b5e9b20cc52'
  fn: totalSupply()(uint256)
  is: '482290634778393'
  says: 'the share supply is 0.00048229 SY at the block: the address is in use'
  for:
  - what
  - whose
- id: decimals
  call: '0xd5cf704dc17403343965b4f9cd4d7b5e9b20cc52'
  fn: decimals()(uint8)
  is: 18
  says: the share token has 18 decimals, so the supply is 0.00048229 tokens
  for:
  - what
- id: base-decimals
  call: '0xd9d920aa40f578ab794426f5c90f6c731d159def'
  fn: decimals()(uint8)
  is: 18
  says: the backing token also has 18 decimals, so the balances are in the same unit
  for:
  - notes
- id: backing
  call: '0xd9d920aa40f578ab794426f5c90f6c731d159def'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd5cf704dc17403343965b4f9cd4d7b5e9b20cc52'
  is: '482290634778393'
  says: the SolvBTC.BBN held here equals the share supply, one per share
  for:
  - what
  - whose
- id: redeem
  source: '0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Solv/PendleSolvBTCBBNSYUpg.sol
  line: 42
  has: _transferOut(SOLV_BTCBBN, receiver, amountSharesToRedeem);
  says: redemption sends the same number of SolvBTC.BBN as the shares redeemed
  for:
  - what
  - whose
- id: paused
  call: '0xd5cf704dc17403343965b4f9cd4d7b5e9b20cc52'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: pause-gates
  source: '0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused
  says: the pause gates transfers only; approvals never pass through it
  for:
  - notes
- id: nonces
  call: '0xd5cf704dc17403343965b4f9cd4d7b5e9b20cc52'
  fn: nonces(address)(uint256)
  args:
  - '0x2ec18A64635d134Bd10C196591D1ea3467f76453'
  is: '0'
  says: the permit below is signed for the holder's first nonce
  for:
  - notes
- id: permit-runs
  call: '0xd5cf704dc17403343965b4f9cd4d7b5e9b20cc52'
  data: '0xd505accf0000000000000000000000002ec18A64635d134Bd10C196591D1ea3467f7645300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001bf784787933c4108ce208ec8f9f7cd8089a17b42ee9bccd9d919c4fb553ab297016b7d0c99e88788661effb4bad2c343c5b60a1fc36c2e7563f0e3bad9a043031'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: 'a permit with a valid signature for a holder is accepted when another address sends it: the signed path
    is live'
  for:
  - what
- id: permit-compares
  call: '0xd5cf704dc17403343965b4f9cd4d7b5e9b20cc52'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0x1111111111111111111111111111111111111111'
  - '1000000000000000000'
  - '4294967295'
  - 27
  - '0x2ddef2647120ba99d3dfc3f0c32a866d87bb9993ca291b6daf6934917c052e5f'
  - '0x3c39e1e16bf5ccfc383b7b18249f19ca96e6aaf6f8efc3dd583bcb4d97813ed2'
  reverts: true
  says: 'a permit signed by another key reverts: the recovered address must be the holder named in the call'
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
- who: r-d5cf704d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY SolvBTC Babylon (live EIP-1967 proxy) lets holders gaslessly permit allowances: permit
    recovers via the ecrecover precompile and requires it to equal the owner named, with no ERC-1271 fallback, so
    under EIP-8151 a holder whose account takes real code loses permit; direct approve keeps working and the pause
    gates transfers only, so the PQ-19 migration notice at INFORMATIONAL stands. Dust economics: 0.00048229 share
    supply backed 1:1 by SolvBTC.BBN held, users'' money. Fix: tell holders permit stops when their account takes
    real code, approve does not. Draft''s proxy claim and 1:1 backing check out; refuter agreed (re-ran a valid
    permit live).'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks re-ran ok at block 26438999: permit recovers through the ecrecover precompile and requires the result to equal the owner named (PendleERC20PermitUpg.sol 51-52), neither ERC-1271 selector is in the 20,165-byte implementation code, direct approve exists and runs from the caller, a live permit with a valid signature succeeded and a wrong-signer permit reverted, and the token is live and unpaused with its 0.00048229 share supply matched 1:1 by SolvBTC.BBN held. PQ-19 migration notice at INFORMATIONAL follows; nothing fails with nobody migrating."
  claims: "0e0bf79867b680288872f8d32f3057b2fa07cc2d1455401d168a9a23f74251da"
related: []
---

## What happens

Pendle's SY SolvBTC Babylon token lets a holder approve a spender by an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. It is 1:1 redeemable for the 0.00048229 SolvBTC.BBN held here; permit still runs at the block.

## Evidence

- [permit](https://etherscan.io/address/0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x859c11a2483fea4b65d1ae7d207cb5395a5b4e34#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs PendleSolvBTCBBNSYUpg. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, hashes the permit struct with the token's EIP-712 domain (name SY SolvBTC Babylon, version 1), recovers the signer with ECDSA on line 51 and requires it to equal the owner on line 52 before setting the allowance; the recovery is the ecrecover precompile (OpenZeppelin ECDSA.sol line 139), which treats an empty result as invalid (line 140). approve (PendleERC20Upg.sol, lines 144-147) sets the caller's own allowance; neither ERC-1271 selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The pause (SYBaseUpg.sol lines 170-178) gates transfers only, not approvals; paused() is false at the block. Deposits mint shares 1:1 in SolvBTC.BBN (_deposit, lines 30-35) and redemption sends the same amount back (_redeem, line 42); the 482,290,634,778,393 raw units held equal the share supply, 0.00048229 tokens. At the block a permit with a valid signature succeeds when another address sends it, and a permit naming a different holder reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit has no such branch (lines 36-55).
- Ruled out: another signed function: the only recovery in the verified source is permit's ECDSA.recover (line 51).
- Ruled out: an unused address: the share supply is 0.00048229 at the block, matched 1:1 by the SolvBTC.BBN held here.
- Ruled out: a closed path: the token is not paused, the pause gates transfers only, and a permit with a valid signature succeeds at the block.
- Ruled out: a rated issue: nothing fails for anyone at the block; the notice only concerns a holder that moves its own account to real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
