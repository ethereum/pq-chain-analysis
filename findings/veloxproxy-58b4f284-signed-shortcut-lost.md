---
id: veloxproxy-58b4f284-signed-shortcut-lost
format: 2
title: "VeloxSwap sellers whose accounts take real code lose signed strategies"
status: confirmed
severity: INFORMATIONAL
justification: "Only the seller's own move to real code stops its signed strategies; it can still swap its tokens directly."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x58b4f284fc53bbf349c5168d3f82323189b9a1c9"
  name: "VeloxProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x58b4f284fc53bbf349c5168d3f82323189b9a1c9#code
  proxy_of: "0xa90004f54ac2dd76d6b357101628a9b2731a1632"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd938d21215e66ec0767ea6404d3639b27c30871c"
value:
  usd: 2250
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Tell sellers that signed strategies fail once their accounts take real code, and that they can still swap directly."
evidence_level: source
checks:
- id: admin
  source: "0xa90004f54ac2dd76d6b357101628a9b2731a1632"
  file: "UniswapV2VeloxSwapV4.sol"
  line: 1051
  has: "override hasAdminRole public returns (uint256 amountOut) {"
  says: "only an account with the admin role can run a signed swap"
  for: [what, notes]
- id: recover
  source: "0xa90004f54ac2dd76d6b357101628a9b2731a1632"
  file: "UniswapV2VeloxSwapV4.sol"
  lines: [1027, 1028]
  has: "require(signer == signedData.seller,\"Invalid signature\");"
  says: "the recovered signer must be the seller named in the strategy"
  for: [what, evidence-1, justification, action, notes]
- id: zero
  source: "0xa90004f54ac2dd76d6b357101628a9b2731a1632"
  file: "UniswapV2VeloxSwapV4.sol"
  lines: [845, 846]
  has: "require(signer != address(0), \"ECDSA: invalid signature\");"
  says: "the recovery reverts when it returns nothing"
  for: [what, justification, action, notes]
- id: pull
  source: "0xa90004f54ac2dd76d6b357101628a9b2731a1632"
  file: "UniswapV2VeloxSwapV4.sol"
  line: 1123
  has: "doTransferIn(signedData.tokenInAddress, signedData.seller, signedData.tokenInAmount)"
  says: "the swap pulls the seller's own tokens through its allowance"
  for: [what, evidence-1, justification, notes]
- id: swap
  call: "0x58b4f284fc53bbf349c5168d3f82323189b9a1c9"
  data: "0x821f234b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000001cd81f8d19893a800000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006385495900000000000000000000000000000000000000000000000000000000000000414ca99adee7b02a138c917ab3d8886ca9c3d60345fb8f8172ac93cdd92d1c526c1b6628d27cf3e15df421849291e5dba8d542261ce30a1fd42d7c13bd8bb35cdc1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000ca0dfa977092d999fa749149fe80420afe747d61000000000000000000000000ebe05c1fc5a8ceb0fc3c1d2c22097bde76cb1773000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000010383b3c3493686cceed40000000000000000000000000000000000000000000000000000000000000009556e697377617056320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004061333934656665666230666633316565343962373231306563383462333033343639346439343861303366616535336561303931646437663362376334323536"
  from: "0x0fba86dba542a8e7296c866c94b973bc9a75e313"
  at: 16071860
  is: "0x00000000000000000000000000000000000000000000000001fd6be75efa148c"
  says: "a real signed strategy, replayed one block before it ran"
  for: [what, evidence-2, notes]
- id: swap-forged
  call: "0x58b4f284fc53bbf349c5168d3f82323189b9a1c9"
  data: "0x821f234b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000001cd81f8d19893a800000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006385495900000000000000000000000000000000000000000000000000000000000000414ca99adee7b02a148c917ab3d8886ca9c3d60345fb8f8172ac93cdd92d1c526c1b6628d27cf3e15df421849291e5dba8d542261ce30a1fd42d7c13bd8bb35cdc1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000ca0dfa977092d999fa749149fe80420afe747d61000000000000000000000000ebe05c1fc5a8ceb0fc3c1d2c22097bde76cb1773000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000010383b3c3493686cceed40000000000000000000000000000000000000000000000000000000000000009556e697377617056320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004061333934656665666230666633316565343962373231306563383462333033343639346439343861303366616535336561303931646437663362376334323536"
  from: "0x0fba86dba542a8e7296c866c94b973bc9a75e313"
  at: 16071860
  reverts: true
  says: "the same strategy is refused when the signature isn't the seller's"
  for: [what, evidence-2, justification, notes]
- id: swap-tx
  tx: "0xd5bd2fbeaa78c40396c63565959ff0ee086e8fba3bf2bf45a9c443921b0def4e"
  to: "0x58b4f284fc53bbf349c5168d3f82323189b9a1c9"
  ok: true
  says: "that strategy ran"
  for: [evidence-2, notes]
- id: relayer
  call: "0x58b4f284fc53bbf349c5168d3f82323189b9a1c9"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x0fba86dba542a8e7296c866c94b973bc9a75e313"]
  is: true
  says: "that relayer still holds the admin role"
  for: [what, notes]
- id: gastoken
  call: "0x58b4f284fc53bbf349c5168d3f82323189b9a1c9"
  fn: "getGasFundingTokenAddress()(address)"
  is: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  says: "a gas token is set: WETH"
  for: [what, notes]
- id: cap
  call: "0x58b4f284fc53bbf349c5168d3f82323189b9a1c9"
  fn: "maxLifetimeGasWithdrawl()(uint256)"
  is: "20000000000000000000"
  says: "the lifetime gas cap is 20 WETH"
  for: [notes]
- id: used
  call: "0x58b4f284fc53bbf349c5168d3f82323189b9a1c9"
  fn: "lifetimeGasWithrawn()(uint256)"
  is: "11240052100600000000"
  says: "of which about 11.24 WETH is used"
  for: [notes]
- id: bypass
  storage: "0x58b4f284fc53bbf349c5168d3f82323189b9a1c9"
  slot: "0x6"
  is: "0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  says: "slot 6 packs the gas token and the switch that skips signatures; the switch is off"
  for: [notes]
- id: fee
  source: "0xa90004f54ac2dd76d6b357101628a9b2731a1632"
  file: "UniswapV2VeloxSwapV4.sol"
  lines: [1205, 1206]
  has: "keep difference in contract address"
  says: "the seller gets the output minus a fee, which stays here"
  for: [whose, notes]
- id: withdraw
  source: "0xa90004f54ac2dd76d6b357101628a9b2731a1632"
  file: "UniswapV2VeloxSwapV4.sol"
  lines: [951, 952]
  has: "function withdrawToken(address token, uint256 amount) onlyOwner override external {"
  says: "only the owner takes out tokens held here"
  for: [whose, notes]
- id: logic
  storage: "0x58b4f284fc53bbf349c5168d3f82323189b9a1c9"
  slot: "0x0"
  is: "0x000000000000000000000000a90004f54ac2dd76d6b357101628a9b2731a1632"
  says: "slot 0 is the code the proxy runs"
  for: [proxy_of, upgradeable, what, notes]
- id: set-logic
  source: "0x58b4f284fc53bbf349c5168d3f82323189b9a1c9"
  file: "VeloxProxy.sol"
  lines: [95, 98]
  has: "function setMainContract(address _c) public onlyOwner returns (bool succeeded) {"
  says: "the owner can switch the proxy to other code"
  for: [upgradeable, notes]
- id: uni
  selector: "0x7a250d5630b4cf539739df2c5dacb4c659f2488d"
  fn: "swapExactTokensForTokens(uint256,uint256,address[],address,uint256)"
  says: "Uniswap's router lets a holder swap its own tokens by a direct call"
  for: [what, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed swap needs the admin role (the relayer still holds it) and the seller's ECDSA signature; sellers can swap directly; `fee` and `withdraw` back whose=operator at the proxy."
  claims: "aa3e2ee3662bd22137393cefa930cb3e681cd1fa0da034172671a3529489bb5c"
related: []
---

## What happens

The operator's relayer sells a user's tokens through this router only with a strategy the user signed with ECDSA. A seller whose account takes real code loses this; an EIP-7702 delegation still works, and the seller can always swap directly on an exchange.

## Evidence

- [sellExactTokensForTokens](https://etherscan.io/address/0xa90004f54ac2dd76d6b357101628a9b2731a1632#code) requires the recovered signer to be the seller before it pulls the seller's tokens.
- A [real strategy](https://etherscan.io/tx/0xd5bd2fbeaa78c40396c63565959ff0ee086e8fba3bf2bf45a9c443921b0def4e) of a seller passes with its signature and is refused with another one.

## Reviewer notes

### Mechanism

VeloxProxy runs the code in its slot 0, 0xa90004f5. Both sellExactTokensForTokens overloads need the admin role (line 778). They decode the seller's strategy, recover its signer (lines 1027 and 845) and require it to be the seller (line 1028), then pull the seller's tokens through its allowance (line 1123), swap them and charge the gas in WETH. Under EIP-8151 a seller with real code recovers to nothing and the strategy reverts. Its tokens never rest here, so it keeps them and can swap them on Uniswap itself.

The path is open at the block: a gas token is set, the gas cap isn't reached, and the relayer of the last swaps still holds the role. The last strategies ran in block 16,071,861.

### Checks

- eth_getCode at block 26,732,540: 3,266 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,732,540: 0xd938d21215e66ec0767ea6404d3639b27c30871c
- Sourcify for 0x58b4f284fc53bbf349c5168d3f82323189b9a1c9: verified, name VeloxProxy
- value at block 26,732,540: 0.00 ETH + 3 priced tokens = $2,250
- What the contract holds, about 1.04 WETH and dust, is the fee kept from swaps (line 1205); only the owner can take it out.
- Ruled out: an ERC-1271 path: the strategy's signer is recovered with ECDSA only (lines 1011 to 1028). The owner can switch signatures off (line 891); the switch is off.
- The address is a proxy: slot 0 and setMainContract show it.
- The code the proxy runs has an entry of its own, `uniswapv2veloxswapv4-a90004f5-signed-shortcut-lost`, which describes that address's own empty settings.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
