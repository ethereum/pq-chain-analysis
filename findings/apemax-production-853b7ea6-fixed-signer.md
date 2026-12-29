---
id: apemax-production-853b7ea6-fixed-signer
format: 2
title: "Presale mints stop if the fixed pricing key's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "If the pricing key takes real code, buyers lose the presale mint and can't make it vouch; only an upgrade replaces it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x853b7ea613c9f8e6bcd21985c0911bdad8422842"
  name: "ApeMax_Production"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x853b7ea613c9f8e6bcd21985c0911bdad8422842#code
  proxy_of: "0x7b0131b516c9694983ba5ef9793ce65c6579d291"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc800283e80adede2c2cbd9b7cc2e6848ca51aa9f"
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: "Upgrade the token to name another pricing key before the current key's account takes real code."
evidence_level: source
checks:
- id: mint
  source: "0x7b0131b516c9694983ba5ef9793ce65c6579d291"
  file: "contracts/ApeMax_Production.sol"
  line: 86
  has: "Helper_Functions.verify_minting_authorization("
  says: "the presale mint checks the price quote first"
  for: [what, evidence-1, notes]
- id: verify
  source: "0x7b0131b516c9694983ba5ef9793ce65c6579d291"
  file: "contracts/Libraries/Helper_Functions.sol"
  lines: [211, 215]
  has: "== Constants.pricing_authority, \"Invalid signature\");"
  says: "the quote must be signed by the pricing authority"
  for: [what, evidence-1, justification, notes]
- id: constant
  source: "0x7b0131b516c9694983ba5ef9793ce65c6579d291"
  file: "contracts/Libraries/Constants.sol"
  line: 25
  has: "address internal constant pricing_authority = 0x83258645a1E202ED1EAA70cAA015DCfaD8557b3b;"
  says: "that key is a constant in the code"
  for: [what, evidence-2, justification, notes]
- id: no-1271
  bytecode: "0x7b0131b516c9694983ba5ef9793ce65c6579d291"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x7b0131b516c9694983ba5ef9793ce65c6579d291"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: real
  call: "0x853b7ea613c9f8e6bcd21985c0911bdad8422842"
  from: "0x0e5c0ec436e1ce48ff41414d48cf20284157948c"
  at: 17280360
  value: 20000000000000000
  data: "0x0faca5ba0000000000000000000000000e5c0ec436e1ce48ff41414d48cf20284157948c00000000000000000000000000000000000000000000000000470de4df820000000000000000000000000000000000000000000000003d04ba46ce80c06ba600000000000000000000000000000000000000000000000000000000006464f8cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cbf96d691558ed3ae052341ea14e79df9e31304bb33e6e5577f8cf59251f335a174003ee22869fe5b9fb92ef3009338d556f249ae1fe3deb429c0d7ce71dea2ae"
  is: "0x"
  says: "a real presale mint, replayed one block before it ran"
  for: [what, evidence-1, justification, notes]
- id: real-other
  call: "0x853b7ea613c9f8e6bcd21985c0911bdad8422842"
  from: "0x0e5c0ec436e1ce48ff41414d48cf20284157948c"
  at: 17280360
  value: 20000000000000000
  data: "0x0faca5ba0000000000000000000000000e5c0ec436e1ce48ff41414d48cf20284157948c00000000000000000000000000000000000000000000000000470de4df820000000000000000000000000000000000000000000000003d04ba46ce80c06ba600000000000000000000000000000000000000000000000000000000006464f8cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cbf96d691558ed3ae052341ea14e79df9e31304bb33e6e5577f8cf59251f315a174003ee22869fe5b9fb92ef3009338d556f249ae1fe3deb429c0d7ce71dea2ae"
  reverts_with: "Invalid signature"
  says: "the same mint is refused when the quote isn't signed by that key"
  for: [what, evidence-1, justification, notes]
- id: real-tx
  tx: "0x39740152d3620ad5d2bda212cb8e0f7ffc972eda417d30d404d8da475ddb74f2"
  to: "0x853b7ea613c9f8e6bcd21985c0911bdad8422842"
  ok: true
  says: "that call succeeded"
  for: [evidence-1, notes]
- id: authority
  code: "0x83258645a1e202ed1eaa70caa015dcfad8557b3b"
  is: "empty"
  says: "the pricing authority has no code"
  for: [what, evidence-2, notes]
- id: admin
  storage: "0x853b7ea613c9f8e6bcd21985c0911bdad8422842"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000c800283e80adede2c2cbd9b7cc2e6848ca51aa9f"
  says: "the proxy's admin contract"
  for: [upgradeable, notes]
- id: upgrade
  call: "0xc800283e80adede2c2cbd9b7cc2e6848ca51aa9f"
  data: "0x99a88ec4000000000000000000000000853b7ea613c9f8e6bcd21985c0911bdad84228420000000000000000000000007b0131b516c9694983ba5ef9793ce65c6579d291"
  from: "0xfe7474462f0d520b3a41bbe3813dd9ae6b5190b8"
  is: "0x"
  says: "its owner can replace the code, and the key with it"
  for: [what, evidence-2, upgradeable, justification, action, notes]
- id: upgrade-other
  call: "0xc800283e80adede2c2cbd9b7cc2e6848ca51aa9f"
  data: "0x99a88ec4000000000000000000000000853b7ea613c9f8e6bcd21985c0911bdad84228420000000000000000000000007b0131b516c9694983ba5ef9793ce65c6579d291"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [justification, notes]
- id: supply
  call: "0x853b7ea613c9f8e6bcd21985c0911bdad8422842"
  fn: "totalSupply()(uint256)"
  is: "800016543831233901955690000000"
  says: "800 billion tokens exist, 16.5 million of them minted in the presale, which may sell 200 billion"
  for: [notes]
- id: logic
  storage: "0x853b7ea613c9f8e6bcd21985c0911bdad8422842"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000007b0131b516c9694983ba5ef9793ce65c6579d291"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x853b7ea613c9f8e6bcd21985c0911bdad8422842"]
  is: "5000000"
  says: "the contract holds 5 USDT, all of the value"
  for: [whose, notes]
- id: owner-now
  call: "0x853b7ea613c9f8e6bcd21985c0911bdad8422842"
  fn: "owner()(address)"
  is: "0xfe7474462f0d520b3a41bbe3813dd9ae6b5190b8"
  says: "the owner"
  for: [whose, notes]
- id: sent-usdt
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fe7474462f0d520b3a41bbe3813dd9ae6b5190b8", "0x000000000000000000000000853b7ea613c9f8e6bcd21985c0911bdad8422842"]
  from: 17192855
  to: 17192855
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000004c4b40"
  says: "the owner paid that USDT in"
  for: [whose, notes]
- id: owner-takes
  source: "0x7b0131b516c9694983ba5ef9793ce65c6579d291"
  file: "contracts/ApeMax_Production.sol"
  line: 472
  has: "function withdraw_currency(uint8 currency_index) public onlyOwner {"
  says: "only the owner takes out the presale money"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: The presale mint needs a quote signed by a constant key (real mint passes, other signature refused); only the proxy owner's upgrade replaces it; whose=operator backed by sent-usdt and owner-takes."
  claims: "487ac81499fe1ef8c433e24e04eacab45e67c2e5ed65917df1503c0ec689dbde"
related: []
---

## What happens

ApeMax sells tokens in a presale only with a price quote signed by one key, written into its code. If that key's account takes real code, every presale mint reverts until the owner upgrades the token with another key. An EIP-7702 delegation keeps working, and tokens already sold stay usable.

## Evidence

- A [real presale mint](https://etherscan.io/tx/0x39740152d3620ad5d2bda212cb8e0f7ffc972eda417d30d404d8da475ddb74f2) passes with the pricing key's signature and is refused with another one.
- The key is a constant in [the code](https://etherscan.io/address/0x7b0131b516c9694983ba5ef9793ce65c6579d291#code); the proxy's owner can replace that code.

## Reviewer notes

### Mechanism

The proxy runs 0x7b0131b516c9694983ba5ef9793ce65c6579d291. mint_apemax calls verify_minting_authorization, which requires a quote less than a day old and an ecrecover result equal to the constant pricing_authority (Helper_Functions.sol, lines 207 to 215). The buyer sends the call and can't make the authority's account vouch. No setter changes the constant, so the proxy's admin, 0xc800283e80adede2c2cbd9b7cc2e6848ca51aa9f, must point to new code. Transfers and staking need no signature.

Amended text: buyers send the mint and lose it when the quote is refused; only an upgrade replaces the key: unfixed third-party (PQ-17).

### Checks

- eth_getCode at block 26,732,540: 2,112 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x7b0131b516c9694983ba5ef9793ce65c6579d291
- EIP-1967 admin slot at block 26,732,540: 0xc800283e80adede2c2cbd9b7cc2e6848ca51aa9f
- Sourcify for 0x853b7ea613c9f8e6bcd21985c0911bdad8422842: verified, name TransparentUpgradeableProxy
- Sourcify for 0x7b0131b516c9694983ba5ef9793ce65c6579d291: verified, name ApeMax_Production
- value at block 26,732,540: 0.00 ETH + 1 priced token = $5
- The code the proxy runs has an entry of its own, `apemax-production-7b0131b5-fixed-signer`, which describes that address: no supply and no upgrade. Here the token is live and upgradeable.
- In use: the last presale mint ran in block 17,280,361; the presale limit is far from reached.
- Whose it is: the 5 USDT came from the owner, who alone can withdraw presale money.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: `whose` filled in, with checks (#6427).
