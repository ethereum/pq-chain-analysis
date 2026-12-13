---
id: bridgevault-312e67b4-committee-signatures
format: 2
title: The Sui bridge's vault pays out on committee keys a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged committee signatures make the bridge empty this vault; the fix is a bridge upgrade the committee signs.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x312e67b47a2a29ae200184949093d92369f80b53"
  name: "BridgeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x312e67b47a2a29ae200184949093d92369f80b53#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
value:
  usd: 15546589
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the Sui bridge committee to post-quantum signatures and upgrade the bridge, which owns this vault, to check them.
evidence_level: source
checks:
- id: owner
  call: '0x312e67b47a2a29ae200184949093d92369f80b53'
  fn: owner()(address)
  is: '0xda3bd1fe1973470312db04551b65f401bc8a92fd'
  says: the Sui bridge owns the vault
  for:
  - notes
  - what
  - evidence-1
- id: only-owner
  source: '0x312e67b47a2a29ae200184949093d92369f80b53'
  file: contracts/BridgeVault.sol
  lines:
  - 37
  - 44
  has: onlyOwner
  says: transferERC20 pays any recipient, and only the owner may call it
  for:
  - notes
  - what
  - evidence-1
- id: vault-of
  call: '0xda3bd1fe1973470312db04551b65f401bc8a92fd'
  fn: vault()(address)
  is: '0x312e67b47a2a29ae200184949093d92369f80b53'
  says: the bridge names this address as the vault it pays from
  for:
  - what
  - evidence-1
- id: bridge-impl
  storage: '0xda3bd1fe1973470312db04551b65f401bc8a92fd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa60f29201aeae592d9ab95747ae1cf425dbb036c'
  says: the bridge proxy runs SuiBridge 0xa60f2920
  for:
  - evidence-2
- id: verified-transfer
  source: '0xa60f29201aeae592d9ab95747ae1cf425dbb036c'
  file: SuiBridge.sol
  line: 61
  has: verifyMessageAndSignatures(message, signatures, BridgeUtils.TOKEN_TRANSFER)
  says: a transfer from Sui runs only after the committee's signatures are verified
  for:
  - what
  - evidence-2
- id: pays-vault
  source: '0xa60f29201aeae592d9ab95747ae1cf425dbb036c'
  file: SuiBridge.sol
  line: 260
  has: vault.transferERC20(tokenAddress, recipientAddress, amount);
  says: the verified transfer pays the signed recipient from the vault
  for:
  - notes
  - what
  - evidence-2
- id: committee
  call: '0xda3bd1fe1973470312db04551b65f401bc8a92fd'
  fn: committee()(address)
  is: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  says: the committee contract the bridge asks
  for:
  - evidence-2
- id: committee-impl
  storage: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  says: the committee runs BridgeCommittee 0xa470ca92
  for:
  - evidence-2
- id: ecdsa
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: BridgeCommittee.sol
  line: 92
  has: (signer,,) = ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s);
  says: each committee signature is recovered with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: transfer-threshold
  source: '0xa60f29201aeae592d9ab95747ae1cf425dbb036c'
  file: BridgeUtils.sol
  line: 56
  has: uint32 public constant TRANSFER_STAKE_REQUIRED = 3334;
  says: a transfer needs a third of the committee's stake
  for:
  - what
  - evidence-2
- id: upgrade-path
  source: '0xa60f29201aeae592d9ab95747ae1cf425dbb036c'
  file: CommitteeUpgradeable.sol
  line: 45
  has: function upgradeWithSignatures(bytes[] memory signatures, BridgeUtils.Message memory message)
  says: the bridge is upgraded only by a message the committee signs
  for:
  - notes
  - action
  - justification
- id: unpaused
  call: '0xda3bd1fe1973470312db04551b65f401bc8a92fd'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x312e67b47a2a29ae200184949093d92369f80b53'
  is: 2559334892368315135439
  says: the vault holds about 2,559 WETH
  for:
  - evidence-3
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x312e67b47a2a29ae200184949093d92369f80b53'
  is: 5720977979432
  says: the vault holds about 5.72 million USDT
  for:
  - evidence-3
  - whose
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x312e67b47a2a29ae200184949093d92369f80b53'
  is: 9064471081
  says: the vault holds about 90.6 WBTC
  for:
  - evidence-3
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner and vault-of tie the vault to SuiBridge; pays-vault and ecdsa show the committee's ECDSA quorum releases it"
  claims: "2f2e980871af2e74ce372ab36e8acce108a8eb020d4d2d6e2477f9412b3b064e"
related:
- suibridge-da3bd1fe-committee-signatures
---

## What happens

This vault holds what users bridge from Ethereum to Sui and pays out whenever the Sui bridge, its owner, tells it to. The bridge pays transfers from Sui on ECDSA signatures of Sui's bridge committee worth a third of its stake, so a quantum attacker who derives those keys can empty it.

## Evidence

- The [vault](https://etherscan.io/address/0x312e67b47a2a29ae200184949093d92369f80b53#code) transfers tokens to any recipient its owner, the [Sui bridge](https://etherscan.io/address/0xda3bd1fe1973470312db04551b65f401bc8a92fd), names.
- The [bridge](https://etherscan.io/address/0xa60f29201aeae592d9ab95747ae1cf425dbb036c#code) pays from it after the [committee](https://etherscan.io/address/0xa470ca92126bd6b6f6e98f3010c7e384f223b63b#code) recovers ECDSA signatures worth a third of the stake.
- The vault holds about 2,559 [WETH](https://etherscan.io/token/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2?a=0x312e67b47a2a29ae200184949093d92369f80b53), 5.72 million USDT and 90.6 WBTC.

## Reviewer notes

### Mechanism

BridgeVault.transferERC20 and transferETH are onlyOwner, and owner() is the SuiBridge proxy, which names this address as vault(). SuiBridge.transferBridgedTokensWithSignatures runs verifyMessageAndSignatures, which calls BridgeCommittee.verifySignatures: each signature is recovered with ECDSA.tryRecover and the members' stake must reach 3,334 of 10,000 for a transfer. The bridge then calls vault.transferERC20 for the signed recipient, within the limiter's per-route cap; a forger with keys worth 5,001 also signs an upgrade or a limit change, so the cap does not hold (see the bridge's card). The vault has no admin of its own and cannot be upgraded: what it pays is decided by the bridge, whose only upgrade path is upgradeWithSignatures signed by the same committee.

### Checks

- eth_getCode at block 26,600,000: 1,866 bytes; not a proxy, no upgrade selector.
- owner() at block 26,600,000: the SuiBridge proxy 0xda3bd1fe.
- Sourcify/Blockscout for 0x312e67b47a2a29ae200184949093d92369f80b53: verified, name BridgeVault
- value at block 26,600,000: 0.00 ETH + 5 priced tokens = $15,546,589
- The bridge's own card counts $0 for the bridge proxy and names the vault's balances; this entry covers the vault itself, as the Snowbridge agent does.
- Rated MEDIUM like the bridge: the fix is an upgrade the committee signs plus members moving to post-quantum keys.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: checked for #1403 against verified source; linked the notes to their checks.
