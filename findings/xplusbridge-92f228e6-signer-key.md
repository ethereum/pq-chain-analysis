---
id: xplusbridge-92f228e6-signer-key
format: 2
title: "XplusBridge pays withdrawals on one relayer's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out all deposits; the owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x92f228e6d9e823caa4ac22df9c5b811cb8820223"
  name: "XplusBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x92f228e6d9e823caa4ac22df9c5b811cb8820223#code
  proxy_of: "0x791c9cf4f28b264239d8aa98773d61aa57d2af1a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8f0c6598102954e88c5033fa5f8113b0a4ff3efd"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum relayer signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x791c9cf4f28b264239d8aa98773d61aa57d2af1a"
  file: "contracts/XplusBridge.sol"
  lines: [296, 297]
  has: "address recoveredAddress = digest.recover(signature); require(recoveredAddress == relayer, \"XplusBridge: invalid signature\");"
  says: "withdraw recovers the signer with ECDSA and requires it to be the stored relayer"
  for: [evidence-1, what, justification, action]
- id: "rotate"
  source: "0x791c9cf4f28b264239d8aa98773d61aa57d2af1a"
  file: "contracts/XplusBridge.sol"
  lines: [148, 150]
  has: "function setRelayer(address _relayer) external onlyOwner { _setRelayer(_relayer); }"
  says: "the owner can set the relayer"
  for: [evidence-2, what]
- id: "setbody"
  source: "0x791c9cf4f28b264239d8aa98773d61aa57d2af1a"
  file: "contracts/XplusBridge.sol"
  lines: [343, 348]
  has: "relayer = _relayer;"
  says: "_setRelayer stores the new relayer address"
  for: [evidence-2, what]
- id: "relayer"
  call: "0x92f228e6d9e823caa4ac22df9c5b811cb8820223"
  fn: "relayer()(address)"
  is: "0x5775f4ce24742c006bf35c1170ef0107d130acf1"
  says: "the stored relayer at the block"
  for: [what]
- id: "owner"
  call: "0x92f228e6d9e823caa4ac22df9c5b811cb8820223"
  fn: "owner()(address)"
  is: "0x3338badfce4ed35d347ba7077dceefa5afb4e42d"
  says: "the bridge's owner at the block"
  for: [evidence-2, what]
- id: "rotatecall"
  call: "0x92f228e6d9e823caa4ac22df9c5b811cb8820223"
  data: "0x6548e9bc0000000000000000000000002de860312b99b737d70abec0676357a11ffdb384"
  from: "0x3338badfce4ed35d347ba7077dceefa5afb4e42d"
  is: "0x"
  says: "setRelayer called by the owner succeeds at the block"
  for: [evidence-2, what]
- id: "notowner"
  call: "0x92f228e6d9e823caa4ac22df9c5b811cb8820223"
  data: "0x6548e9bc0000000000000000000000002de860312b99b737d70abec0676357a11ffdb384"
  from: "0x2de860312b99b737d70abec0676357a11ffdb384"
  reverts_with: "caller is not the owner"
  says: "setRelayer called by another account reverts"
  for: [evidence-2]
- id: "adminowner"
  call: "0x8f0c6598102954e88c5033fa5f8113b0a4ff3efd"
  fn: "owner()(address)"
  is: "0x3338badfce4ed35d347ba7077dceefa5afb4e42d"
  says: "the proxy's admin is owned by the bridge's owner"
  for: [evidence-2]
- id: "proxy-admin"
  storage: "0x92f228e6d9e823caa4ac22df9c5b811cb8820223"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000008f0c6598102954e88c5033fa5f8113b0a4ff3efd"
  says: "the proxy's admin contract is 0x8f0c…3efd"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x8f0c6598102954e88c5033fa5f8113b0a4ff3efd"
  fn: "owner()(address)"
  is: "0x3338badfce4ed35d347ba7077dceefa5afb4e42d"
  says: "the admin contract's owner is 0x3338…e42d"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x8f0c6598102954e88c5033fa5f8113b0a4ff3efd"
  data: "0x99a88ec400000000000000000000000092f228e6d9e823caa4ac22df9c5b811cb8820223000000000000000000000000791c9cf4f28b264239d8aa98773d61aa57d2af1a"
  from: "0x3338badfce4ed35d347ba7077dceefa5afb4e42d"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x3338…e42d calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x8f0c6598102954e88c5033fa5f8113b0a4ff3efd"
  data: "0x99a88ec400000000000000000000000092f228e6d9e823caa4ac22df9c5b811cb8820223000000000000000000000000791c9cf4f28b264239d8aa98773d61aa57d2af1a"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "daily-cap"
  source: "0x791c9cf4f28b264239d8aa98773d61aa57d2af1a"
  file: "contracts/XplusBridge.sol"
  lines: [269, 272]
  has: "withdrawData.dailyWithdrawCount + amount <= tokenInfo.dailyMaxWithdraw,"
  says: "a withdrawal to a recipient that is not exempted must stay within the token's daily maximum"
  for: [notes]
- id: "cap-setters"
  source: "0x791c9cf4f28b264239d8aa98773d61aa57d2af1a"
  file: "contracts/XplusBridge.sol"
  lines: [160, 164]
  has: "function setExemptedAddress(address _user, bool _allowed) external onlyOperator {"
  says: "the operator sets the daily maximum and the exempted recipients"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (249-297) pays on the stored relayer's EIP-712 signature within a daily cap the operator sets; the owner holds the proxy admin and do-upgrade passes from it"
  claims: "68514bb677a3b71978a0afb8b5170d29c1e28c3927d77f243f96832270790e7f"
related:
- xplusbridge-92f228e6-rotate-signer-before-migrating
---

## What happens

This bridge pays withdrawals of ETH and tokens on a deposit record that one stored relayer signed with ECDSA. A quantum attacker who derives that key can sign withdrawals of everything deposited to any address.

## Evidence

- [withdraw](https://etherscan.io/address/0x791c9cf4f28b264239d8aa98773d61aa57d2af1a#code) recovers the signature with ECDSA and requires it to equal the stored relayer.
- [setRelayer](https://etherscan.io/address/0x791c9cf4f28b264239d8aa98773d61aa57d2af1a#code) lets the [owner](https://etherscan.io/address/0x3338badfce4ed35d347ba7077dceefa5afb4e42d) replace the relayer; the same account owns the proxy's admin.

## Reviewer notes

### Mechanism

withdraw (249-308) builds an EIP-712 digest of the deposit, recovers the signer with OpenZeppelin ECDSA (296), requires the stored relayer (297) and pays. Each token's withdrawals are capped per day unless the recipient is exempted (269-274), and the operator sets both (160-166), so the cap slows a drain without stopping it. setRelayer is the owner's; the same account owns the proxy's admin. The last withdrawal was in 2023. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x791c9cf4f28b264239d8aa98773d61aa57d2af1a
- EIP-1967 admin slot at block 26,700,000: 0x8f0c6598102954e88c5033fa5f8113b0a4ff3efd
- Sourcify for 0x92f228e6d9e823caa4ac22df9c5b811cb8820223: verified, name TransparentUpgradeableProxy
- Sourcify for 0x791c9cf4f28b264239d8aa98773d61aa57d2af1a: verified, name XplusBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second signature being needed: the relayer's alone passes.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): added the daily withdrawal cap the signed path passes; the owner's upgrade is the fix, so MEDIUM stands whatever one payout can take.
