---
id: contract-9f42a800-fixed-signer
format: 2
title: "Vaults lock for good if two of their custodian's three signers take real code"
status: "candidate"
severity: CRITICAL
justification: "Anyone sends the signers' signatures and can't make them vouch; neither the signers nor the custodian can be replaced."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-12-29
block: 26734000
contract:
  address: '0x9f42a800c80c18646a9e9e475e6451196e16888e'
  project: gemini
  code: decompiled
  code_url: code/0x8d063c670c8bbb934e7275ad68627a24357d7bcc409365b52ac404499a3dd90c.sol
  copies: 3
  family: ef2d21577eb11b13fdb59c4c11cfb08f
  upgradeable: 'no'
value:
  usd: 3312378
  basis: "escrow"
activity:
  txs_90d: 40
impact: funds-locked
unfixed: third-party
action: "Pay the vaults out to a custodian with replaceable signers before two of the three signers take real code."
evidence_level: executed
checks:
- id: dispatch
  bytecode: '0x9f42a800c80c18646a9e9e475e6451196e16888e'
  has: 6080604052600436106100955763ffffffff60e060020a6000350416631d972d41811461009a5780633b3d5b88146100cf5780635badbe4c146101015780639c36e14114610128578063a5ee79d31461013d578063a706a2e214610157578063c6dbdf6114610182578063c8ccaebc146101b3578063d4ecba4f146101c8578063da4b667214610226578063ea21d12d14610254575b
  says: 'the full dispatcher: eleven selectors, none a signer setter'
  for:
  - notes
  - justification
  - what
- id: recoverfail
  replay: '0x0d667b2e4db07f70321113bed69608e6ab8035686f626bf80a0403add67f38f6'
  run: eip8151_signer_code
  ok: false
  says: the real completeUnlock call fails when a signer's account has real code
  for:
  - evidence-1
  - what
- id: recoverdeleg
  replay: '0x0d667b2e4db07f70321113bed69608e6ab8035686f626bf80a0403add67f38f6'
  run: eip8151_signer_delegated
  ok: true
  says: the same call still succeeds when the signer holds an EIP-7702 delegation
  for:
  - evidence-1
  - what
- id: no-caller
  bytecode: '0x9f42a800c80c18646a9e9e475e6451196e16888e'
  has: '5b600087815260026020526040812080546001820154600160a060020a036401000000008204169060e060020a0284808315156102bc57600080fd5b600160a060020a0384166000908152600360209081526040808320600160e060020a0319871684529091529020546002870154116102f957600080fd5b60018e8e8e8e604051600081526020016040526040518085600019166000191681526020018460ff1660ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000865af1158015610370573d6000803e3d6000fd5b505060408051601f190151600160a060020a03811660009081526001602052919091205490935060ff16151590506103a757600080fd5b60018e8b8b8b604051600081526020016040526040518085600019166000191681526020018460ff1660ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000865af115801561041e573d6000803e3d6000fd5b505060408051601f190151600160a060020a03811660009081526001602052919091205490925060ff161515905061045557600080fd5b600160a060020a03828116908216141561046e57600080fd5b600486015460ff168015610489575060055486600301544203105b156104e6577f3799203e067f005a6c8f34114ec2a3c13028f7059ad4e15694497a8428eddfc06005548760030154018f6040518083815260200182600019166000191681526020019250505060405180910390a1600096506107ce565b60045486600301544203101561054e577f3799203e067f005a6c8f34114ec2a3c13028f7059ad4e15694497a8428eddfc06004548760030154018f6040518083815260200182600019166000191681526020019250505060405180910390a1600096506107ce565b60003031111561057657604051'
  says: 'completeUnlock''s body from 0x281 to 0x55b holds no CALLER opcode, so it checks no sender'
  for:
  - what
  - notes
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
  says: "the record of the vaults found and of the fork runs: request, time lock and payout, all sent by a stranger"
  for: [what, evidence-1, evidence-2, justification, notes]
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Custodian (Gemini-Custodian layout; 3 copies, 34 calls in 90 days): completeUnlock
    recovers two ECDSA signatures against a set of three signers fixed at construction, no setter; it releases funds
    from vault 0xd69b0089 (10,547 ETH), which names it as sole custodian. Locks once two of the three signers take
    real code. Re-rated HIGH to INFORMATIONAL, PQ-17. The refuter objected that nothing on chain shows the ETH is
    users''; the reader set whose to not established.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The signing key is fixed, or replaced only by the same keys' signatures, and the affected users send the transaction themselves (the payout pays the caller, or the entry takes any caller, backed by the card's checks). Under the amended text that is the third-party case: the users who lose send, and the key's account runs no code there to vouch. It stays a migration notice at INFORMATIONAL."
  claims: "b25ef1e5cfc189f7c3dc59c2e80e05522d1c4fecc91ddcc43e4ca489ea99a50b"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 7 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "8ca46b67fd0ee3b9578858049d75d5000087a1fc32b3655a55ca973bbb650b0c"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 7 checks and header facts re-ran ok, no other card covers this issue; the signer set is written by no function and the custodian has no upgrade path: CRITICAL by R3/R4."
  claims: "8ca46b67fd0ee3b9578858049d75d5000087a1fc32b3655a55ca973bbb650b0c"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer code replay fails and delegation succeeds, no caller check, no signer setter, vaults pay only to this custodian, and 2,093.80 ETH matches the helper read."
  claims: "e0bac6bbc5c0846629539829061de12bd582615b5e4b8755757400aebba6bcd7"
related:
- contract-9f42a800-signer-quorum
---

## What happens

This custodian releases the ETH of 455 vaults on two ECDSA signatures from three fixed signers; anyone may send them. If two signers' accounts take real code, no vault can pay out again: the sender can't make them vouch, and nothing replaces a signer or the custodian. The vaults held 2,093 ETH.

## Evidence

- A [real completeUnlock call](https://etherscan.io/tx/0x0d667b2e4db07f70321113bed69608e6ab8035686f626bf80a0403add67f38f6) fails once a signer's account has real code, and still succeeds with a delegation.
- [The largest vault](https://etherscan.io/address/0xeb4d872069a0f97e631df36dc58d8274038c0bc5) held 786.96 ETH; the 54 vaults that hold any held 2,093.80. They pay out only when this contract calls.

## Reviewer notes

### Mechanism

Disassembled runtime, no verified source. completeUnlock (0x3b3d5b88) recovers two signatures with ecrecover, requires two different members of signerSet (slot 1), waits for the request's time lock and calls the vault. It checks no caller (no-caller). None of the eleven selectors writes signerSet, so the three signers of the constructor stay; all three are accounts with no code.

A vault has three functions that pay out (ETH 0x2c8ef841, ERC-20 0xbab8965d, ERC-721 0x5aa79b6b), and each takes calls from the custodian only. It has no owner, no other exit and no function that changes the custodian. So whoever waits for a payout has no other way out. Amended text: the sender can't make a signer's code vouch, and nothing replaces the signers: unfixed third-party (patterns.md PQ-17).

The rating stands: no update path, and funds lock for good. The newer vaults of the same deployer answer to another custodian, contract-635c7e2d, which can be replaced.

### Checks

- Header facts: this address alone, at block 26,734,000; 3 addresses run this code.
- Vaults: read from every contract the deployer created and from Xatu's storage history; both give 455 (record `fork-run`).
- Value: the ETH of the 54 vaults that hold any, at $1,581.99. Their other tokens, worth about $34,000, are left out.
- Ruled out: a setter for the signer set, and an upgrade of the custodian: the dispatcher lists every entry point, and there is no proxy slot.
- Ruled out: another exit from a vault: `vault-refuses-others`, and the vault's whole dispatcher, read in the bytecode.
- Who loses: whoever waits for a payout from a vault. The card shows neither a gate that limits the sender to Gemini nor that the money is Gemini's own, so the amended text doesn't cover it: third-party (the census on #6034, 2026-12-29). The deployer names the team, not the owner of the ETH, so `whose` stays empty. If Gemini shows the money is its own, the card becomes covered.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
- 2026-12-29: value corrected for #6288: the card showed $0. 455 vaults name this custodian, not one, and they held 2,093.80 ETH. Read again at block 26,734,000 instead of 26,438,999, when one vault alone held 10,547 ETH. A candidate again until `whose` is settled and it is checked anew.
- 2026-12-29: the team named from the deployer; a check added that no function of a vault changes its custodian.
- 2026-12-29: the question on whose money it is answered by the census (#6034): `third-party` stands while `whose` is empty.
