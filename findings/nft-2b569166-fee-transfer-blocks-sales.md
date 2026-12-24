---
id: nft-2b569166-fee-transfer-blocks-sales
format: 2
title: "Card holders can't redeem ETH if the owner's wallet takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Users lose their way out when the operator's wallet takes code; the owner can name another."
category: migration-notice
pattern: PQ-41
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x2b569166416c05e908220a395e1899ad6761a05f"
  name: "NFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2b569166416c05e908220a395e1899ad6761a05f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0a5b2276483b6e04d590baaa5660a732d5862d27"
value:
  usd: 2572
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Transfer ownership to an account that stays plain before the owner's wallet takes real code."
evidence_level: source
checks:
- id: "fee"
  source: "0x2b569166416c05e908220a395e1899ad6761a05f"
  file: "contracts/NFT.sol"
  line: 176
  has: "payable(owner()).transfer(fee);"
  says: "the fee goes out by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "percent"
  source: "0x2b569166416c05e908220a395e1899ad6761a05f"
  file: "contracts/NFT.sol"
  lines:
  - 172
  - 173
  has: "uint256 fee = (refund * 2) / 10;"
  says: "the owner's fee is a fifth of the refund"
  for:
  - what
  - justification
- id: "buy-fee"
  source: "0x2b569166416c05e908220a395e1899ad6761a05f"
  file: "contracts/NFT.sol"
  line: 166
  has: "payable(owner()).transfer(fee);"
  says: "purchases pay the owner's fee by the same transfer"
  for:
  - notes
- id: "renounce"
  source: "0x2b569166416c05e908220a395e1899ad6761a05f"
  file: "contracts/NFT.sol"
  line: 54
  has: "revert(\"can't renounceOwnership here\");"
  says: "renounceOwnership is blocked"
  for:
  - notes
- id: "burn-active"
  call: "0x2b569166416c05e908220a395e1899ad6761a05f"
  fn: "isBurnActive()(bool)"
  is: true
  says: "burn is switched on at the block"
  for:
  - what
  - notes
- id: "owner-code"
  code: "0x0a5b2276483b6e04d590baaa5660a732d5862d27"
  is: "empty"
  says: "the owner has no code at the block"
  for:
  - notes
- id: "wallet-now"
  call: "0x2b569166416c05e908220a395e1899ad6761a05f"
  fn: "owner()(address)"
  is: "0x0a5b2276483b6e04d590baaa5660a732d5862d27"
  says: "the wallet that gets the fee at the block"
  for:
  - what
  - evidence-3
  - notes
- id: "handover"
  selector: "0x2b569166416c05e908220a395e1899ad6761a05f"
  fn: "transferOwnership(address)"
  says: "the owner can hand ownership, and with it the fee, to another account"
  for:
  - what
  - justification
  - action
- id: "sale-plain"
  call: "0x2b569166416c05e908220a395e1899ad6761a05f"
  data: "0x42966c680000000000000000000000000000000000000000000000000000000000000004"
  from: "0x1d266f7b8ef57d635746fbf3cf89c9d712e19c29"
  is: "0x00000000000000000000000000000000000000000000000000f0e5c058ba6f4e"
  says: "a user's redemption succeeds at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "sale-coded"
  call: "0x2b569166416c05e908220a395e1899ad6761a05f"
  data: "0x42966c680000000000000000000000000000000000000000000000000000000000000004"
  from: "0x1d266f7b8ef57d635746fbf3cf89c9d712e19c29"
  override: {"0x0a5b2276483b6e04d590baaa5660a732d5862d27": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same redemption reverts once the wallet has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "last"
  tx: "0x5eeed710a1ba4204c719a4795b41f27e6ff350b6e71fb4030ce7687ef63f42be"
  to: "0x2b569166416c05e908220a395e1899ad6761a05f"
  ok: true
  says: "a real redemption succeeded"
  for:
  - evidence-2
- id: "wallet-code"
  code: "0x0a5b2276483b6e04d590baaa5660a732d5862d27"
  is: "empty"
  says: "the wallet has no code at the block"
  for:
  - evidence-3
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2b569166416c05e908220a395e1899ad6761a05f"]
  is: 1695165217391304349
  says: "the contract holds 1.70 ETH"
  for:
  - evidence-3
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a5c3-0b2d-7505-9b5f-022c5dd17d81, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: burn sends 20% to owner() by transfer (line 176); a redemption succeeds with owner plain and reverts with code; transferOwnership lets the owner name another account"
  claims: "a6b0509a3bf39b2185f9f853a2ee57f28b1a204814791628c8dbd1365c67c56c"
related: []
---

## What happens

Burning a card here pays its holder a share of the contract's ETH and first sends 20% of that share to the owner with a 2,300-gas transfer. If the owner's wallet takes code that needs more gas, every redemption reverts until it hands ownership to another account.

## Evidence

- [burn](https://etherscan.io/address/0x2b569166416c05e908220a395e1899ad6761a05f#code) sends the operator's fee with transfer, before the user is paid or credited.
- [A real redemption](https://etherscan.io/tx/0x5eeed710a1ba4204c719a4795b41f27e6ff350b6e71fb4030ce7687ef63f42be) succeeded. One tried at the block succeeds too, and reverts once the wallet has code that needs more than 2,300 gas.
- [The contract](https://etherscan.io/address/0x2b569166416c05e908220a395e1899ad6761a05f) holds 1.70 ETH, and the operator wallet has no code today.

## Reviewer notes

### Mechanism

burn (line 170 of contracts/NFT.sol) computes balance / totalSupply, sends a fifth of it with payable(owner()).transfer (line 176) and the rest to the caller. It is switched on (isBurnActive). Purchases send their fee the same way. transferOwnership, called by the owner itself, names another account; renounceOwnership is blocked, so the owner is never the zero address. burn does not check in this function that the caller holds the card; ERC721A's _burn(tokenId, true) does.

At the block: 1.70 ETH; fee wallet 0x0a5b2276483b6e04d590baaa5660a732d5862d27, without code. The ETH is what card holders redeem. The operator acts first here, so nothing fails until it moves the wallet to real code. A user who warms the wallet with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone.

### Checks

- eth_getCode at block 26,690,000: 17,861 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x0a5b2276483b6e04d590baaa5660a732d5862d27
- Sourcify for 0x2b569166416c05e908220a395e1899ad6761a05f: verified, name NFT
- value at block 26,690,000: 1.70 ETH + 1 priced token = $2,572
- isBurnActive() at block 26,690,000: true; owner() 0x0a5b2276, no code; buyAmount pays the same fee (line 166); renounceOwnership reverts (line 54).
- Ruled out: a fixed gas amount that fails for everyone at activation: the redemption succeeds while the wallet is plain.
- Ruled out: a fee the call can do without: it is a transfer, so its failure reverts the call.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
- 2026-12-24: #4981: confirmed after reading the source and re-running the checks at block 26,690,000.
