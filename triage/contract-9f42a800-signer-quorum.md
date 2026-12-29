---
id: contract-9f42a800-signer-quorum
format: 2
title: "Two forged keys empty custody vaults whose custodian can never change"
status: candidate
severity: "CRITICAL"
justification: "Two of three forged keys pay out every vault; nothing can change the vaults' custodian or its signers."
category: "quantum-exposure"
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26734000
contract:
  address: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  name:
  project: gemini
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9f42a800c80c18646a9e9e475e6451196e16888e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3312378
  whose:
  basis: "escrow"
activity:
  txs_90d: 40
  last:
impact: "funds-loss"
action: "Pay each vault out, by the signers' normal withdrawals, to a contract that checks post-quantum signatures."
evidence_level: "executed"
checks:
- id: signer-1
  call: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  fn: "signerSet(address)(bool)"
  args: ["0x7f669bfc0e8e58d7725428974e5d96d1aee59969"]
  is: True
  says: "signer 1 of three"
  for: [what, justification, notes]
- id: signer-1-plain
  code: "0x7f669bfc0e8e58d7725428974e5d96d1aee59969"
  is: "empty"
  says: "it is an account with no code"
  for: [notes, action]
- id: signer-2
  call: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  fn: "signerSet(address)(bool)"
  args: ["0xcf81afebda49f2be906efe9fb79da324ec8bf713"]
  is: True
  says: "signer 2 of three"
  for: [what, justification, notes]
- id: signer-2-plain
  code: "0xcf81afebda49f2be906efe9fb79da324ec8bf713"
  is: "empty"
  says: "it is an account with no code"
  for: [notes, action]
- id: signer-3
  call: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  fn: "signerSet(address)(bool)"
  args: ["0x2bdb56ed15daa309036865f9972013ebe76c6c57"]
  is: True
  says: "signer 3 of three"
  for: [what, justification, notes]
- id: signer-3-plain
  code: "0x2bdb56ed15daa309036865f9972013ebe76c6c57"
  is: "empty"
  says: "it is an account with no code"
  for: [notes, action]
- id: two-signers
  call: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x9f42a800c80c18646a9e9e475e6451196e16888e": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x0000000000000000eb4d872069a0f97e631df36dc58d8274038c0bc52c8ef841", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006553f100", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x62e0e5353a761a1ee8079326312d6d074469be783ea0793b129ecff83868bc17": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0xeb4d872069a0f97e631df36dc58d8274038c0bc5": {"stateDiff": {"0x281feef23679ab8b71bb620f89246a9114af02ee96b12c38b2032a61bb480c92": "0x000000000000000000000000babababababababababababababababababababa", "0x281feef23679ab8b71bb620f89246a9114af02ee96b12c38b2032a61bb480c93": "0x0000000000000000000000000000000000000000000000008ac7230489e80000"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a run with two test keys in the signers' place: a stranger's call completes a request for 10 ETH from a vault"
  for: [what, evidence-1, justification, notes]
- id: one-signer
  call: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x9f42a800c80c18646a9e9e475e6451196e16888e": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x0000000000000000eb4d872069a0f97e631df36dc58d8274038c0bc52c8ef841", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006553f100", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0xeb4d872069a0f97e631df36dc58d8274038c0bc5": {"stateDiff": {"0x281feef23679ab8b71bb620f89246a9114af02ee96b12c38b2032a61bb480c92": "0x000000000000000000000000babababababababababababababababababababa", "0x281feef23679ab8b71bb620f89246a9114af02ee96b12c38b2032a61bb480c93": "0x0000000000000000000000000000000000000000000000008ac7230489e80000"}}}
  reverts: True
  says: "with only one of the two keys in the list, the same call is refused"
  for: [what, evidence-1, justification, notes]
- id: time-lock
  call: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x9f42a800c80c18646a9e9e475e6451196e16888e": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x0000000000000000eb4d872069a0f97e631df36dc58d8274038c0bc52c8ef841", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006b333c63", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x62e0e5353a761a1ee8079326312d6d074469be783ea0793b129ecff83868bc17": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0xeb4d872069a0f97e631df36dc58d8274038c0bc5": {"stateDiff": {"0x281feef23679ab8b71bb620f89246a9114af02ee96b12c38b2032a61bb480c92": "0x000000000000000000000000babababababababababababababababababababa", "0x281feef23679ab8b71bb620f89246a9114af02ee96b12c38b2032a61bb480c93": "0x0000000000000000000000000000000000000000000000008ac7230489e80000"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "an hour after the request the same call pays nothing: a time lock runs first"
  for: [notes]
- id: fork-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/85f20ca8e1c6e74912bbe23ba77b6a2b9801b20a/custody-vaults/README.md"
  says: "fork runs: two signers' keys pay 700 ETH from the largest vault to a fresh address of the requester's choice"
  for: [what, evidence-1, evidence-2, justification, action, notes]
- id: vaults-eth
  call: "0x000000000000000000000000000000000000c0de"
  data: "0xeb4d872069a0f97e631df36dc58d8274038c0bc50c8d88fc589c410a6e5d72535a1806f5169773fcd69b0089d9ca950640f5dc9931a41a5965f00303c08483c97b195b6b8ca6ffcad1c337c2dface65df0d59bcc543c196941e0ec13234bcb925543010c7f14494744976d82475f6d9e8929a6b6bada12a3741a816aec3b183d29117bad0906f1f15233c3608aa1477f89dedc16f36c58c33f20f5d1bf66535a3a79c7eb98d9ced2e7d7292acaf526c3880d83f93a458f5384089309115c86e37bf50795238b177f64c2225c016021e0ad7a7904398e598bb43bc447dbfb513d25df56b4c3f5258d477a395d4b7358245a5db2ce557a5662187a9f51e6980aaf7634a781416a9326cd66c0daa0f411e6d86db8b30709ad3800b91bf53686da2db1feb71557ced4aa1f2446883c18c4d070bb7bb4f6bb4b62fcc3aaf87794ad414cc29f21a8ee76c5fb7119898971c115399cfffcf759f054ca2660589ef51ee568042b8619c9f08bd54f0d348fa79f6ec81197d22eef984d3ecb24a4f6c0a0acd06bbf5c539cc0a4c7ca12dfceb71cb90d5dddfdae4de4aad112acd1dd5288a9908ceea6ccacc50fee7a0f0a6ed79e9987a0d1878dbd10fbf56e9d4a51a5be512664c5abf1ffd17acd87265749d2c3e34bb06e73cee26afff4187dae63f251c4d81bea06d76a05bf73799c2ff346da31b4cd3ea222f719a47937e0159bc944382f25007f544363fcdffaf9f16cd2558ac0ab08ebfd8df059cb73092a0d081088c6de2550787a838e494da262fd5cc29f29fa58f6c6e78d1783af7fbba134f7e934bad4974128ba41863551be6a6245be6e7d6690b624f2f788c9c4d182ce54c190c5d2bbb45c6d7d167cbf4c30b313f0f2422ef8b542f665174016235c484bd8b06cba11b475d0ced0e84ac5b023e390f3b5a546ec90e0c36fd2c23c67d5bf3d6c7ad40eb348979750782c35e0e84f627130da6461b77c887c6bd740708ef96f79fa90e6f6bc41e6e18339a20c13bfc85b9270c71281bb6e796f936ebf7d8c341f9b13d0f8ee8e9058b9cf161f772c485080351f82f6c5f56a0dd211d063b43e86fd05c01ea57ad253b77c79246c4b8bd12948ec4a267b151a9e66aac8d0bf435c9ec7a304aa6ebfcd886e4e0a120a89bcd6c403d21fedfb2bf9dffca90712b85dc24b9213e4a5bce502edfe41b8181a9fcf056cdae03dd537de110e6d18507f82285610d02eb7ea1936b1ebca183cf1b291040df86bc1ea289746a9b2da6e0500c61ac3b6f6f80ab1e23c42ad29d46afeda5c8d4f5185cd87c808d23aed9deb9e62a67fb21ac3273d1bd0fc676b82800fb42e86b24ec6135f50c80d3c49267a23573d7f87f9aec0fcf855a7d422dfdfa2a524dd73aa42f0f652abfd96403ad7c30257af5faddeeee065e4873168e7233b67a4d1431bf6f7c341a82711898654054cb377cce6544d6ef88deba6e1c32dd1d5e97d8baadd3b383442ba6f2903ca1349f89a00ba3ce0d95aca93f784ae34548d7a3f9b05db0c"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x5f5f5b368110601057505f5260205ff35b803560601c63375b74c360e01b5f5260205f60045f845afa505f51739f42a800c80c18646a9e9e475e6451196e16888e146048575f5ffd5b3182019150601401600256"}}
  is: "0x0000000000000000000000000000000000000000000000718160a16166250646"
  says: "a small helper adds up the ETH of 54 vaults, and stops if one of them names another custodian: 2,093.80 ETH"
  for: [what, evidence-2, justification, whose, notes]
- id: largest-old
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xeb4d872069a0f97e631df36dc58d8274038c0bc5"]
  is: "786961390979241265006"
  says: "the largest of them holds 786.96 ETH"
  for: [evidence-2, notes]
- id: largest-old-custodian
  call: "0xeb4d872069a0f97e631df36dc58d8274038c0bc5"
  fn: "custodian()(address)"
  is: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  says: "it names this contract as its custodian"
  for: [what, evidence-2, notes]
- id: vault-refuses-others
  call: "0xeb4d872069a0f97e631df36dc58d8274038c0bc5"
  data: "0x2c8ef8411111111111111111111111111111111111111111111111111111111111111111"
  from: "0x9999999999999999999999999999999999999999"
  reverts: True
  says: "the vault refuses a payout call from any other account"
  for: [what, evidence-2, justification, notes]
- id: vault-exits
  bytecode: "0xeb4d872069a0f97e631df36dc58d8274038c0bc5"
  has: "632c8ef841"
  says: "the ETH payout function"
  for: [justification, notes]
- id: vault-functions
  bytecode: "0xeb4d872069a0f97e631df36dc58d8274038c0bc5"
  has: "6080604052600436106100b95763ffffffff7c0100000000000000000000000000000000000000000000000000000000600035041663150b7a0281146100ff5780632c8ef8411461016d578063375b74c314610185578063441e15d0146101b6578063522b3d17146101f1578063526327f2146102335780635aa79b6b1461026957806360de3a2614610281578063bab8965d146102ab578063cb81fecf146102c3578063eb9b6816146102d8578063ecf644f1146102f0575b"
  says: "all twelve functions of the largest vault: three requests, three payouts, five reads and the NFT receiver; none sets a custodian"
  for: [what, justification, action, notes]
- id: deployer
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000004c2f150fc90fed3d8281114c2349f1906cde5346000000000000000000000000000000000000000000000000000000000000006a0000000000000000000000000000000000000000000000000000000000000078"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x5f5b8060051b602001361115610083578060051b6020013580610100116100435761d89460f01b5f3560501b175f52608260f81b8160e81b1760165250601961005a565b61d69460f01b5f3560501b175f5260f81b60165260175b5f2073ffffffffffffffffffffffffffffffffffffffff168160051b6101000152600101610001565b60051b610100f3"}}
  is: "0x000000000000000000000000056fd409e1d7a124bd7017459dfea2f387b6d5cd0000000000000000000000009f42a800c80c18646a9e9e475e6451196e16888e"
  says: "two contracts 0x4c2f150f created: the Gemini dollar and this custodian"
  for: [project, notes]
- id: gusd-name
  call: "0x056fd409e1d7a124bd7017459dfea2f387b6d5cd"
  fn: "name()(string)"
  is: "Gemini dollar"
  says: "that token is the Gemini dollar"
  for: [project, notes]
- id: no-owner
  selector: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  fn: "owner()"
  absent: true
  says: "the contract has no owner"
  for: [notes, justification]
- id: not-a-proxy
  storage: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [notes, justification]
- id: no-upgrade-to
  selector: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [notes, justification]
- id: no-upgrade-call
  selector: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "nor an upgradeToAndCall function"
  for: [notes, justification]
- id: no-delegatecall
  bytecode: "0x9f42a800c80c18646a9e9e475e6451196e16888e"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [notes, justification]
- id: dispatch
  bytecode: '0x9f42a800c80c18646a9e9e475e6451196e16888e'
  has: 6080604052600436106100955763ffffffff60e060020a6000350416631d972d41811461009a5780633b3d5b88146100cf5780635badbe4c146101015780639c36e14114610128578063a5ee79d31461013d578063a706a2e214610157578063c6dbdf6114610182578063c8ccaebc146101b3578063d4ecba4f146101c8578063da4b667214610226578063ea21d12d14610254575b
  says: 'the full dispatcher: eleven selectors, none a signer setter'
  for:
  - notes
  - justification
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-9f42a800-fixed-signer
- contract-635c7e2d-signer-quorum
---

## What happens

This custodian releases the ETH of 455 vaults on two ECDSA signatures from three fixed signers. A quantum attacker who forges two of those keys needs nothing else: anyone may enter a request and complete it. The vaults held 2,093 ETH, and nothing can give them another custodian.

## Evidence

- [The custodian](https://etherscan.io/address/0x9f42a800c80c18646a9e9e475e6451196e16888e#code) takes two of its three signers' signatures. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/85f20ca8e1c6e74912bbe23ba77b6a2b9801b20a/custody-vaults/README.md), a stranger with two forged ones took 700 ETH from the largest vault after three days.
- [The largest vault](https://etherscan.io/address/0xeb4d872069a0f97e631df36dc58d8274038c0bc5) held 786.96 ETH; the 54 vaults that hold any held 2,093.80. They pay out only when this contract calls.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and run. A vault takes a request to pay ETH, a token or an NFT from anyone, and pays only when its custodian calls. requestUnlock (0xa706a2e2) at the custodian is open to anyone who stakes 1 ETH, and completeUnlock (0x3b3d5b88) checks no sender: it recovers two signatures with ecrecover, requires two different members of signerSet, waits for a time lock (2 hours for requests by the fixed account 0x4c2f150f, three days for others) and calls the vault. No function cancels a request. The signers' keys can be recovered from the signatures already on chain.

The signer set has no setter, the custodian no upgrade, and the vaults keep this custodian for good. Rated CRITICAL (exposure rubric, step 3). Something that could be done: two signers can pay each vault out to any address, as the fork run does with 700 ETH. AGENTS.md, "A fix", does not count a payout by the forgeable signers. If Gemini says it will do this, the card becomes MEDIUM (step 5). The newer vaults of the same deployer answer to contract-635c7e2d.

### Checks

- eth_getCode at block 26,734,000: 3,490 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,734,000: no answer
- Sourcify and Etherscan for 0x9f42a800c80c18646a9e9e475e6451196e16888e: not verified
- Value: the ETH of the 54 vaults that hold any, at the ETH price the scaffold reads ($1,581.99). Their other tokens, worth about $34,000, are left out.

### Questions

- How much of what the vaults hold belongs to customers and how much to Gemini? The deployer and the wallet lists name Gemini, not the owners. `whose` stays empty until the census answers.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26734000.
- 2026-12-29: filed for #6288, while the value of contract-9f42a800-fixed-signer was corrected.
- 2026-12-29: the team named from the deployer; a check added that no function of a vault changes its custodian.
- 2026-12-29: the census rated it MEDIUM (#6288, 11:15), counting the signers' payouts to any address as a fix, and withdrew that at 11:29: AGENTS.md leaves such payouts out. CRITICAL stands.
- 2026-12-29: checks added that it has no owner, no proxy and no upgrade (batch 28, #6034).
