---
id: xcertdeploygateway-984e781a-signed-shortcut-lost
format: 2
title: Makers whose accounts take real code lose signed token deploy orders
status: confirmed
severity: INFORMATIONAL
justification: A maker with real code loses the signed order, but can create the same token contract by a direct
  call.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x984e781a6c09b433493767755f7b072183ce7bff'
  name: XcertDeployGateway
  project: 0xcert
  code: verified
  code_url: https://etherscan.io/address/0x984e781a6c09b433493767755f7b072183ce7bff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers whose accounts take real code to call the deploy contract directly instead of signing a deploy
  order.
evidence_level: source
checks:
- id: ecdsa
  source: '0x984e781a6c09b433493767755f7b072183ce7bff'
  file: XcertDeployGateway.sol
  line: 1765
  has: return _signer == ecrecover(
  says: an order counts when ecrecover returns the named signer (the other two prefixes, lines 1778 and 1791, do
    the same)
  for:
  - evidence-1
  - justification
  - what
- id: sig-any
  source: '0x984e781a6c09b433493767755f7b072183ce7bff'
  file: XcertDeployGateway.sol
  lines:
  - 1669
  - 1676
  has: _data.maker,
  says: performAnyTaker requires the signature of the order's maker
  for:
  - evidence-1
  - justification
  - what
- id: sig-perform
  source: '0x984e781a6c09b433493767755f7b072183ce7bff'
  file: XcertDeployGateway.sol
  lines:
  - 1635
  - 1642
  has: _data.maker,
  says: perform requires the same maker signature
  for:
  - evidence-1
  - justification
  - what
- id: any-sender
  source: '0x984e781a6c09b433493767755f7b072183ce7bff'
  file: XcertDeployGateway.sol
  lines:
  - 1660
  - 1691
  has: address xcert = _doActionsReplaceZeroAddress(_data);
  says: performAnyTaker has no check of msg.sender, so the maker itself may send it
  for:
  - notes
- id: gateway-deploys
  source: '0x984e781a6c09b433493767755f7b072183ce7bff'
  file: XcertDeployGateway.sol
  lines:
  - 1853
  - 1868
  has: _xcert = xcertDeployProxy.deploy(
  says: the filled order calls deploy on the deploy contract with the order's token data and the gateway's five
    stored proxies
  for:
  - what
- id: direct
  source: '0x14cb2fdab641af08bdd1ef4edc4eefa4c751dd83'
  file: XcertDeployProxy.sol
  lines:
  - 1449
  - 1466
  has: new XcertCustom(
  says: deploy is public, checks neither caller nor signature, and creates the token contract from its arguments
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deploy-proxy
  call: '0x984e781a6c09b433493767755f7b072183ce7bff'
  fn: xcertDeployProxy()(address)
  is: '0x14Cb2fdab641AF08BdD1EF4edc4Eefa4C751DD83'
  says: the deploy contract this gateway uses at the block
  for:
  - action
  - evidence-2
  - what
- id: direct-runs
  call: '0x14cb2fdab641af08bdd1ef4edc4eefa4c751dd83'
  data: '0x01181d85000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024000000000000000000000000071556c38f44e17ec21f355bd18416155000bf5a60000000000000000000000006eefae076aa3a4f83cecde690672d5735f169ace0000000000000000000000002c3ba3407aa5650aba7101e20bd99bc5f9b0e4d00000000000000000000000006ad81cc888270ea2258adafe270100eebec124490000000000000000000000005522c775ae13a2763b0b1711633de3e1bf37848f000000000000000000000000744e60db927f62bd9853fbba61029f770c179e560000000000000000000000000000000000000000000000000000000000000004546573740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000035453540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x71556C38F44e17EC21F355Bd18416155000BF5a6'
  is: '0x0000000000000000000000004db351e82d1b5d27a8bbc83f25439c961d9295f4'
  says: called directly by an ordinary account, with the same token data and the gateway's five proxies, deploy
    returns a new token contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signed-runs
  call: '0x984e781a6c09b433493767755f7b072183ce7bff'
  data: '0xef48e40c00000000000000000000000000000000000000000000000000000000000000a0682e89caa85c851fb2cf22fe97d865e6a824aa7478173f879cbfac8e8aa3b466788cbb9e70c584c2771603ef92e74047e8b6466840403f3d9312502127409c1c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000071556c38f44e17ec21f355bd18416155000bf5a6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000071556c38f44e17ec21f355bd18416155000bf5a60000000000000000000000000000000000000000000000000000000000000004546573740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000035453540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x71556C38F44e17EC21F355Bd18416155000BF5a6'
  is: 0x
  says: a maker's validly signed test order, sent by the maker itself, completes at the block
  for:
  - what
- id: signed-refused
  call: '0x984e781a6c09b433493767755f7b072183ce7bff'
  data: '0xef48e40c00000000000000000000000000000000000000000000000000000000000000a0682e89caa85c851fb2cf22fe97d865e6a824aa7478173f879cbfac8e8aa3b466788cbb9e70c584c2771603ef92e74047e8b6466840403f3d9312502127409c1c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000071556c38f44e17ec21f355bd18416155000bf5a6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000071556c38f44e17ec21f355bd18416155000bf5a60000000000000000000000000000000000000000000000000000000000000004546573740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000035453540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x71556C38F44e17EC21F355Bd18416155000BF5a6'
  reverts_with: 009004
  says: the same order from the same maker, with a signature that does not recover to it, reverts with INVALID_SIGNATURE
  for:
  - what
- id: able
  call: '0x7bc5790fd0c23f45f29f893df2de8965a3e51f15'
  fn: isAble(address,uint256)(bool)
  args:
  - '0x984e781a6c09b433493767755f7b072183ce7bff'
  - 16
  is: true
  says: the token transfer proxy lets this gateway execute
  for:
  - notes
- id: transfer-proxy
  call: '0x984e781a6c09b433493767755f7b072183ce7bff'
  fn: tokenTransferProxy()(address)
  is: '0x7Bc5790Fd0C23F45f29f893DF2De8965A3e51F15'
  says: the transfer proxy this gateway uses
  for:
  - notes
- id: cancel
  source: '0x984e781a6c09b433493767755f7b072183ce7bff'
  file: XcertDeployGateway.sol
  line: 1699
  has: require(_data.maker == msg.sender, MAKER_NOT_EQUAL_TO_SENDER);
  says: a maker cancels an order by a direct call
  for:
  - notes
- id: no-1271
  bytecode: '0x984e781a6c09b433493767755f7b072183ce7bff'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: no-1271-old
  bytecode: '0x984e781a6c09b433493767755f7b072183ce7bff'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: idle-then
  nonce: '0x14cb2fdab641af08bdd1ef4edc4eefa4c751dd83'
  is: 5
  at: 11000000
  says: the deploy contract had created four contracts by block 11,000,000 (October 2020)
  for:
  - what
- id: idle-now
  nonce: '0x14cb2fdab641af08bdd1ef4edc4eefa4c751dd83'
  is: 5
  says: it has created none since
  for:
  - what
- id: team
  ref: https://github.com/0xcert/framework/blob/88c8ec7107a86b5aecd2ac943a4df100ba602bac/packages/0xcert-ethereum-generic-provider/src/core/helpers.ts#L13
  says: 0xcert's own framework names this address its mainnet asset ledger deploy gateway
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-984e781a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-185, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: 0xcert deploy gateway; moved from PQ-21 to PQ-19, INFORMATIONAL. A maker whose account takes real
    code loses the signed order but can create the same token contract by a direct call to the deploy contract.
    No unfixed: the maker can also send the order itself and vouch. The refuter agreed; no correction.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (1754-1800) is ecrecover only; XcertDeployProxy.deploy (1449) is open and a simulated direct call with the gateway's five proxies creates the token."
  claims: "6465ab8594a3509e8d666ef47b48781acbda486b51dcaf4655aa8dba0ff4b08f"
related: []
---

## What happens

This gateway creates a token contract from an order its maker signed with ECDSA. If the maker's account takes real code, the order is refused; an EIP-7702 delegation still works. The maker can call the deploy contract directly instead. That contract has created nothing since 2020.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x984e781a6c09b433493767755f7b072183ce7bff#code) accepts an order when ecrecover returns its maker; it has no ERC-1271 path.
- [deploy](https://etherscan.io/address/0x14cb2fdab641af08bdd1ef4edc4eefa4c751dd83#code) on the deploy contract is public and asks for no signature.

## Reviewer notes

### Mechanism

perform (lines 1625-1657) requires the named taker as sender; performAnyTaker (1660-1691) takes any sender. Both require an unexpired order and isValidSignature(maker, claim, signature), which compares ecrecover's answer with the maker (1754-1800), then that the claim is neither cancelled nor performed. The order then moves the maker's payment through tokenTransferProxy and calls xcertDeployProxy.deploy with the order's token data and five stored proxies (1803-1869). Under EIP-8151 a maker with real code recovers nothing and both functions revert with 009004. The deploy contract's own deploy function is public with no caller or signature check, so the maker gets the same token contract, with the same owner and proxies, by calling it directly; it then pays its own gas and owes no taker. The maker can also send performAnyTaker itself, so under the amended text its account can vouch in that transaction. At the block the transfer proxy grants the gateway its execute ability and a signed test order completes in a read-only call, so the path is live, though the deploy contract's nonce has stood at 5 since block 11,000,000 at the latest.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: entry only by one's own signature: the same token contract can be created by a direct call to the deploy contract, simulated at the block from an ordinary account.
- Ruled out: a case the amended text does not cover (the row's lead: the taker must send perform): performAnyTaker has no caller check, so the maker can send it and vouch in the same transaction.
- Ruled out: an ERC-1271 path: neither selector is in the code.
- Ruled out: a closed path: the transfer proxy still lets the gateway execute, and a signed test order with a zero payment completes in a read-only call.
- Ruled out: a signature another party relies on later: it is checked in the same call that deploys, and the maker can cancel an unfilled order by a direct call (line 1699).
- Ruled out: a break with nobody migrating: ecrecover is called through Solidity with no gas amount in the source.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
