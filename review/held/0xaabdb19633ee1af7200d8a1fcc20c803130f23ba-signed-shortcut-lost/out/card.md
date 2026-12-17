[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Lista holders lose permit when their account takes real code

Contract: ListaOFTv2 0xaabdb19633ee1af7200d8a1fcc20c803130f23ba · project lista-dao
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9a44a846dfe98b78ac1fd4060acea09079df743d#code)

Why this severity: A holder whose account takes real code loses the gasless permit path; a direct approve still works, so nothing locks.

What happens: This bridged LISTA token lets holders grant spending rights with a signature (permit) or by calling approve directly. permit recovers the signer and requires it to equal the holder. A holder whose account takes real code loses permit (an EIP-7702 delegation still works); approve keeps working.

What the team can do: Grant spender allowances by calling approve directly once your account takes real code; permit no longer accepts your key.

Evidence:
- permit() recovers the signer with ecrecover and requires it to equal the holder ([verified source](https://etherscan.io/address/0x9a44a846dfe98b78ac1fd4060acea09079df743d#code)).
- approve() grants the same allowance by a direct call, with no signature ([verified source](https://etherscan.io/address/0x9a44a846dfe98b78ac1fd4060acea09079df743d#code)).
