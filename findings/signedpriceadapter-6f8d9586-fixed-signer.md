---
id: signedpriceadapter-6f8d9586-fixed-signer
format: 2
title: 'SignedPriceAdapter: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: If the key takes real code, readers of the feed lose the fresh price and can't make it vouch; nothing replaces
  it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x6f8d95864f2bddb6fef198918369c9a6f7e60430"
  name: "SignedPriceAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6f8d95864f2bddb6fef198918369c9a6f7e60430#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/42dc589b66c6bda4b7fa877627affebf17c6c8ee/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: recover
  source: '0x6f8d95864f2bddb6fef198918369c9a6f7e60430'
  file: src/adapters/SignedPriceAdapter.sol
  line: 76
  has: address recovered = ecrecover(digest, v, r, s);
  says: post recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6f8d95864f2bddb6fef198918369c9a6f7e60430'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6f8d95864f2bddb6fef198918369c9a6f7e60430'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6f8d95864f2bddb6fef198918369c9a6f7e60430'
  file: src/adapters/SignedPriceAdapter.sol
  line: 77
  has: if (recovered == address(0) || recovered != signer) revert BadSignature();
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x6f8d95864f2bddb6fef198918369c9a6f7e60430'
  file: src/adapters/SignedPriceAdapter.sol
  line: 42
  has: signer = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: who-sends
  source: '0x6f8d95864f2bddb6fef198918369c9a6f7e60430'
  file: src/adapters/SignedPriceAdapter.sol
  line: 61
  has: function post(address _token, uint256 price1e8, uint256 timestamp, uint8 v, bytes32 r, bytes32 s)
  says: post does not test its sender; whoever holds the signature sends it
  for:
  - what
  - justification
  - notes
- id: signer
  call: '0x6f8d95864f2bddb6fef198918369c9a6f7e60430'
  fn: signer()(address)
  is: '0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f'
  says: the signer fixed at deployment is 0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f at the block
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f'
  is: empty
  says: the signer's account at the block
  for:
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f'
  is: 0
  says: the signer has sent 0 transactions
  for:
  - notes
- id: open
  call: '0x6f8d95864f2bddb6fef198918369c9a6f7e60430'
  data: '0x81741ca700000000000000000000000068749665ff8d2d112fa859aa293f07a622782f380000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b2b2c0f000000000000000000000000000000000000000000000000000000000000001badf09c59f4dbe28667a7b8de0e25a7f2fa254da28224b9d8294115f35525a4ee6acebab85a8632cb9838814f08f38f14b5c6c4ff7257fb0fdb56a25c823572cf'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x6f8d95864f2bddb6fef198918369c9a6f7e60430':
      code: '0x6080604090808252600480361015610015575f80fd5b5f3560e01c918263053f14da146105895750816315db04fc1461056e57816319d8ac6114610550578163238ac9331461050d57816338d52e0f146100f957816363043e9b146104d357816381741ca7146102715781639c8ea9b014610237578163a3e6ba9414610215578163a3f4df7e146101c9578163d069aab91461012157508063f698da25146100fe578063fc0c546a146100f95763ffa1ad74146100ba575f80fd5b346100f5575f3660031901126100f55780516100f1916100d9826105e6565b60018252603160f81b60208301525191829182610616565b0390f35b5f80fd5b6105a2565b50346100f5575f3660031901126100f55760209061011a61065d565b9051908152f35b9050346100f5575f3660031901126100f55781517f24722ca7c0b5bf3cb86c3ba2a744be97a5182a11deb30fc63d8422038a341cb9602082019081527f00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c86001600160a01b031682850152838252606082019290919067ffffffffffffffff8411828510176101b6575082602094525190208152f35b604190634e487b7160e01b5f525260245ffd5b82346100f5575f3660031901126100f55780516100f1916101e9826105e6565b60158252744d756c74695661756c745369676e6564507269636560581b60208301525191829182610616565b82346100f5575f3660031901126100f5575f5460015482519182526020820152f35b82346100f5575f3660031901126100f557602090517fc86fefa88a82086dff9b7d4984c655aa1dedd967de589242c4921ea8a7e4e4918152f35b82346100f55760c03660031901126100f5576001600160a01b0391803583811691908290036100f557602435936044359260643560ff81168091036100f557827f00000000000000000000000068749665ff8d2d112fa859aa293f07a622782f381682036104c35786156104b3576001548511156104a357603c42018042116104905785116104805761030261065d565b9086519160208301937fc86fefa88a82086dff9b7d4984c655aa1dedd967de589242c4921ea8a7e4e4918552888401528860608401528660808401526080835260a0830167ffffffffffffffff948482108683111761046d57818a528451902060c085019261190160f01b845260c286015260e2850152604281526101208401948186109086111761045a57848952519020835261014082015260843561016082015260a435610180909101525f80805260209160809060015afa1561045057805f51168015918215610423575b5050610415577f7a8a2382db37a990f65ade09d749ddbd33fb03553cf5a3d95734d3a2b84eb38b6060858585825f5580600155815192835260208301523390820152a1005b8251635cd5d23360e01b8152fd5b7f00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8161415905085806103d0565b83513d5f823e3d90fd5b604187634e487b7160e01b5f525260245ffd5b604188634e487b7160e01b5f525260245ffd5b855163c6072fe960e01b81528490fd5b601185634e487b7160e01b5f525260245ffd5b8551637c01d16560e11b81528490fd5b8551634dfba02360e01b81528490fd5b8551635079ff7560e11b81528490fd5b82346100f5575f3660031901126100f557602090517f24722ca7c0b5bf3cb86c3ba2a744be97a5182a11deb30fc63d8422038a341cb98152f35b82346100f5575f3660031901126100f557517f00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c86001600160a01b03168152602090f35b82346100f5575f3660031901126100f5576020906001549051908152f35b82346100f5575f3660031901126100f55760209051603c8152f35b346100f5575f3660031901126100f5576020905f548152f35b346100f5575f3660031901126100f5576040517f00000000000000000000000068749665ff8d2d112fa859aa293f07a622782f386001600160a01b03168152602090f35b6040810190811067ffffffffffffffff82111761060257604052565b634e487b7160e01b5f52604160045260245ffd5b602080825282518183018190529093925f5b82811061064957505060409293505f838284010152601f8019910116010190565b818101860151848201604001528501610628565b744d756c74695661756c745369676e6564507269636560581b6020604051610684816105e6565b601581520152603160f81b602060405161069d816105e6565b60018152015260405160208101907f8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f82527f18af2c3ee017dec9706247b43a633b8c7c39c997824a040c1e2de2a5aed121cf60408201527fc89efdaa54c0f20c7adf612882df0950f5a951637e0307cdcb4c672f298b8bc660608201524660808201523060a082015260a0815260c0810181811067ffffffffffffffff821117610602576040525190209056fea2646970667358221220d15dfe1a54252f8391702493f9adf99e577f1be61970ec2d9ef87a79d2a5d03964736f6c63430008180033'
  is: '0x'
  says: "with a test key as the signer in the code, a price it signed is posted by any account"
  for: [what, evidence-1, justification]
- id: wrong-signer
  call: '0x6f8d95864f2bddb6fef198918369c9a6f7e60430'
  data: '0x81741ca700000000000000000000000068749665ff8d2d112fa859aa293f07a622782f380000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b2b2c0f000000000000000000000000000000000000000000000000000000000000001badf09c59f4dbe28667a7b8de0e25a7f2fa254da28224b9d8294115f35525a4ee6acebab85a8632cb9838814f08f38f14b5c6c4ff7257fb0fdb56a25c823572cf'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x5cd5d233'
  says: "the same post is refused with the real signer (BadSignature)"
  for: [evidence-1, justification]
- id: last-post
  call: '0x6f8d95864f2bddb6fef198918369c9a6f7e60430'
  fn: lastTimestamp()(uint256)
  is: 1797860711
  says: "the last price posted here is dated 2026-12-21"
  for: [what, notes]
- id: vault-price
  call: "0xef5c08463ada80f8e093a0723a46100d014e9036"
  data: "0x73d62b46"
  is: "0x0000000000000000000000008d6a9df69d57cc2c5ba1d02c89c4b785f27a0eb9"
  at: 26730000
  says: "the vault takes its prices from the price reader 0x8d6a9df6"
  for: [what, justification, notes]
- id: price-source
  storage: "0x8d6a9df69d57cc2c5ba1d02c89c4b785f27a0eb9"
  slot: "0xb44bbecda099fd792ad1186ba7188175fa34487c6b4356c7c1321bb4922290c3"
  is: "0x0000000000000000000000786f8d95864f2bddb6fef198918369c9a6f7e60430"
  at: 26730000
  says: "that reader names this adapter as a price source"
  for: [what, justification, notes]
- id: vault-beneficiary
  call: "0xef5c08463ada80f8e093a0723a46100d014e9036"
  fn: "beneficiary()(address)"
  is: "0x3c5ab0647265a5d9ba4304cda13bd1f95b92e076"
  at: 26730000
  says: "the account the vault pays"
  for: [what, justification, notes]
- id: vault-ends
  call: "0xef5c08463ada80f8e093a0723a46100d014e9036"
  fn: "termEnd()(uint256)"
  is: 1798835987
  at: 26730000
  says: "the vault's term ends on 2027-01-01"
  for: [what, justification, notes]
- id: sweep-early
  call: "0xef5c08463ada80f8e093a0723a46100d014e9036"
  data: "0xf4d1e0cb"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xdac17f958d2ee523a2206206994597c13d831ec7": {"stateDiff": {"0x65830caf19e00be45ee7f33fc37a3694ff213999d867327013b334de420b366f": "0x00000000000000000000000000000000000000000000000000000000004c4b40"}}}
  reverts_with: "0xb7205159"
  at: 26730000
  says: "before that, with 5 USDT put in the vault, a sweep is refused (NotTerminal)"
  for: [what, justification, notes]
- id: sweep-usdt
  call: "0xef5c08463ada80f8e093a0723a46100d014e9036"
  data: "0xf4d1e0cb"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xdac17f958d2ee523a2206206994597c13d831ec7": {"stateDiff": {"0x65830caf19e00be45ee7f33fc37a3694ff213999d867327013b334de420b366f": "0x00000000000000000000000000000000000000000000000000000000004c4b40"}}, "0xef5c08463ada80f8e093a0723a46100d014e9036": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000006": "0x00000000000000000000000000000001000000006b000000000000006ae00000"}}}
  is: "0x"
  at: 26730000
  says: "with the term's dates moved into the past, an unrelated account's sweep passes"
  for: [what, justification, notes]
- id: sweep-fork
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/30029d564c6a5cd4bc8261ac5fb633a22e73f9a8/feed-readers/vault-sweep/README.md"
  says: "on a fork one second after the end, an unrelated account's sweep sends the vault's USDT to the beneficiary"
  for: [what, justification, notes]
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer immutable, no setter. With a test key in the code a post passes; with the real code it reverts. The last price posted here is dated 2026-12-21. Anyone can send a post; readers lose the price and cannot make the key vouch."
  claims: "96731d3615f3806693ac701da43d3cfbd6b79af9d4c3cc3ea9913678585bcc2f"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reader 0xef5c0846 is backed: vault-price and price-source tie it to this adapter, sweep-early and sweep-usdt show an unrelated sweep pays the beneficiary after the term, without a price."
  claims: "46f80d5383fcce62eae98987201ea914938b88f598d80c3a2e3f8be2724e98d7"
related:
- signedpriceadapter-ecedc5e0-fixed-signer
---

## What happens

SignedPriceAdapter accepts a price only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its prices are refused, and no function replaces it. Readers of the feed can't make the key vouch. The last price posted here is dated 2026-12-21.

## Evidence

- [post](https://etherscan.io/address/0x6f8d95864f2bddb6fef198918369c9a6f7e60430#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6f8d95864f2bddb6fef198918369c9a6f7e60430#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x2f30...a35f](https://etherscan.io/address/0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f), an account without code.

## Reviewer notes

### Mechanism

The same verified SignedPriceAdapter as the card signedpriceadapter-ecedc5e0-fixed-signer. post (src/adapters/SignedPriceAdapter.sol, line 61) recovers a signer on line 76 and tests it on line 77 against the signer written on line 42 at deployment; no other function writes it, and neither isValidSignature selector is in the code. At the block signer() is 0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f (empty, nonce 0). Readers of the feed lose when posts stop, and the contract never calls the key's account, so nobody who loses can make it vouch: unfixed third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): the price reader of the unverified trading vault 0xef5c0846. Its term ends on 2027-01-01. From then on anyone can call its sweep, which pays the vault's beneficiary without this price (`sweep-early`, `sweep-usdt`, `sweep-fork`). So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- eth_getCode at block 26,690,000: 1,920 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0x6f8d95864f2bddb6fef198918369c9a6f7e60430: verified, name SignedPriceAdapter
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Path: open. With a test key in place of the signer in the code a price posts at the block; with the real code it reverts with BadSignature. The last price posted here is dated 2026-12-21; nothing on chain closes the adapter.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of signedpriceadapter-ecedc5e0-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5109), who read the code and the signer, and posted a price with a test key in the code at the block.
- 2026-12-28: its readers named from a search; the rating stays (#6070).
- 2026-12-28: shows on the vault itself that anyone can sweep it after its term (#6194).
