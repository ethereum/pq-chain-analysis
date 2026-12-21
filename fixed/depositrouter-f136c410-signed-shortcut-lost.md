---
id: depositrouter-f136c410-signed-shortcut-lost
format: 2
title: Polymarket deposit router loses relayed deposits for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the gasless relay stops for a depositor with real code; it can still deposit directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf136c4101e06fd6cde533ba20473b2c1f80cafd6'
  name: DepositRouter
  project: polymarket
  code: verified
  code_url: https://etherscan.io/address/0xf136c4101e06fd6cde533ba20473b2c1f80cafd6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1c35e441b21e528dd8385fd41d1578be18e247d3'
value:
  usd: 1573
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Check deposit signatures through ERC-1271 for depositors whose accounts have real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf136c4101e06fd6cde533ba20473b2c1f80cafd6'
  file: contracts/DepositRouter.sol
  line: 276
  has: require(from == ECDSA.recover(digest, sig.v, sig.r, sig.s)
  says: the recovered address must equal the depositor named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-deposit
  source: '0xf136c4101e06fd6cde533ba20473b2c1f80cafd6'
  file: contracts/DepositRouter.sol
  lines:
  - 212
  - 216
  has: _verifyDepositSig(from, depositRecipient, fee, maxBlock, depositSig);
  says: deposit runs only for a registered relayer and always checks the depositor's signature
  for:
  - what
- id: name
  source: '0xf136c4101e06fd6cde533ba20473b2c1f80cafd6'
  file: contracts/DepositRouter.sol
  line: 62
  has: string public constant NAME = "Polymarket Deposit Router";
  says: the verified source names the contract Polymarket Deposit Router
  for:
  - project
  - what
- id: relayers
  call: '0xf136c4101e06fd6cde533ba20473b2c1f80cafd6'
  fn: isRegistered(address)(bool)
  args:
  - '0xdA85b2Cac8Da0D683232837ECdf71315FD6de74E'
  is: true
  says: a relayer is registered at the block
  for:
  - what
- id: fees
  source: '0xf136c4101e06fd6cde533ba20473b2c1f80cafd6'
  file: contracts/DepositRouter.sol
  lines:
  - 170
  - 178
  has: rootToken.transfer(to, amount);
  says: a relayer claims its collected fees by a direct call, with no signature
  for:
  - whose
- id: fees-relayer
  call: '0xf136c4101e06fd6cde533ba20473b2c1f80cafd6'
  fn: collectedFees(address)(uint256)
  args:
  - '0xdA85b2Cac8Da0D683232837ECdf71315FD6de74E'
  is: '1513897380'
  says: the registered relayer has 1,513.9 USDC of collected fees
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf136c4101e06fd6cde533ba20473b2c1f80cafd6'
  is: '1555351948'
  says: the router holds 1,555.35 USDC
  for:
  - whose
- id: stake-line
  source: '0xf136c4101e06fd6cde533ba20473b2c1f80cafd6'
  file: contracts/DepositRouter.sol
  line: 260
  has: '(bool success, ) = relay.call{ value: previousStake }("");'
  says: a relayer's stake is refunded by a full-gas call on deregister
  for:
  - whose
- id: stake-relayer
  call: '0xf136c4101e06fd6cde533ba20473b2c1f80cafd6'
  fn: relayerStake(address)(uint256)
  args:
  - '0xdA85b2Cac8Da0D683232837ECdf71315FD6de74E'
  is: '10000000000000000'
  says: the registered relayer staked 0.01 ETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf136c4101e06fd6cde533ba20473b2c1f80cafd6'
  is: '10000000000000000'
  says: the router holds 0.01 ETH, the relayer's stake
  for:
  - whose
- id: rcm-impl
  call: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  fn: implementation()(address)
  args: []
  is: '0xF0235dCa8fb0D3999685724dCBB9DD00c5d62DFa'
  says: Polygon's RootChainManager proxy runs this implementation at the block
  for:
  - justification
  - what
- id: rcm-deposit
  selector: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  fn: depositFor(address,address,bytes)
  says: the RootChainManager implementation has depositFor, the direct deposit to Polygon
  for:
  - justification
  - what
- id: rcm-open
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: contracts/root/RootChainManager/RootChainManager.sol
  lines:
  - 278
  - 282
  has: "address user,\n        address rootToken,\n        bytes calldata depositData\n    ) external override {"
  says: depositFor takes the user to credit as an argument and is external with no caller modifier
  for:
  - justification
  - what
- id: rcm-pull
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: contracts/root/RootChainManager/RootChainManager.sol
  lines:
  - 326
  - 328
  has: "ITokenPredicate(predicateAddress).lockTokens(\n            _msgSender(),\n            user,"
  says: the tokens are locked from the caller (_msgSender) for the named user
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f136c410, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DepositRouter (verified): it relays a USDC deposit to Polygon''s bridge only on the depositor''s
    own ECDSA signature, by calling RootChainManager.depositFor(recipient, USDC, amount - fee), and has no ERC-1271
    path. RootChainManager.depositFor is open to any caller for any user and locks the tokens from the caller (source
    checks on its implementation), so it is the same deposit for the same user without the relay. Re-rated LOW ->
    INFORMATIONAL PQ-19, liveness, per the lead''s ruling on #874: relayers that hold none of the user''s funds
    are PQ-19. whose operator: the 1,555 USDC and 0.01 ETH held are relayer fees and a relayer''s stake. History:
    the author filed PQ-16; the first refuter argued PQ-19; the lead agreed; the author rewrote the draft with the
    direct-path checks; the second refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit requires from == ECDSA.recover (DepositRouter.sol:276) with no ERC-1271; the direct path RootChainManager.depositFor is open and pulls from the caller (rcm-open, rcm-pull)"
  claims: "9e02b8dfe32e87ba2e0376a011a78f73845cb58660f663799a881cbddae1e440"
related: []
---

## What happens

Polymarket's deposit router lets a registered relayer bridge a user's USDC to Polygon when the user signs the deposit with ECDSA. A depositor whose account takes real code loses only this gasless deposit and can still call depositFor on Polygon's bridge directly; an EIP-7702 delegation still works.

## Evidence

- [_verifyDepositSig](https://etherscan.io/address/0xf136c4101e06fd6cde533ba20473b2c1f80cafd6#code) requires the address recovered with ECDSA to equal the depositor named in the call.

## Reviewer notes

### Mechanism

deposit (DepositRouter.sol 200-247) is callable only by a registered relayer (line 212). It calls _verifyDepositSig (272-277), which builds an EIP-712 digest over relayer, recipient, fee, maxBlock and the depositor's nonce and requires from == ECDSA.recover(...), with no ERC-1271 or code-size branch. It then pulls the USDC by receiveWithAuthorization, deposits it to Polygon through RootChainManager.depositFor and credits the fee to the relayer. No other function in the contract deposits for a user. The contract holds only relayer fees (claimFees, 170-178, a direct call) and relayer stakes (refunded by deregister through a full-gas call, 251-264); neither needs a signature. The same deposit stays open by a direct call to RootChainManager.depositFor (proxy 0xa0c68c63..., implementation 0xf0235dca...). Pattern per the lead's ruling on #874.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct deposit in this contract: deposit is the only function that moves a user's USDC, and it always checks the depositor's signature (lines 200-247).
- Ruled out: path closed: one relayer is registered at the block, and anyone can register by staking (line 142), so the path is open.
- Ruled out: funds held for users: the USDC held is almost all the registered relayer's collected fees and the ETH is its stake; both leave by direct calls without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
