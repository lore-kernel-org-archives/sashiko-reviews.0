Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258890;
	b=nREONkvvDKavu5G3sLlQv4chFKrqDks692/9YxNe1Wo9oMhqKjYST3md797S9U6Gt7jX
	 DOmC+jR7QVfBx0Fvt2+ZWboyOPl6aL7iWsvrPKGlGvSClqCMDil9oHSGv4x5hhh/+VJXw
	 ps6cLZMlbjF0HyxIGh2kjBmwH4wdxIABPtbhodgjKOM0gobOPPodW8DNhR4LizE0IR2Tq
	 xHeNVfadbM3THJUFgErVZIquor5BhH9kye8wNw4Thkub/jANIDY61XiQuTad0c3E97+DG
	 YhDQXOK3gKRLSwZa5xFhVji8MmdpFLizJ6Y2Nmfj3NHNJOkRmPNfJPxPbZ6xqp2VBvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nMGLdgvY7ft+qBCPJu7Tv814XGFkdIsbYO7bx5o5g0k=;
	b=mYE/DJ5Yt37QsFT6/zQxw6tyVSBuz+M0JWaQ/6ml4cJzHKTtVBXaQygegRflqR/ndvyy
	 99/uByCyLexn/5ActvHel5mNveLDu+l62tLUcjfl9sLflJs2bvjEXAYH+wmZtcXr4NnFK
	 mStgZIQ4BsMvOmFZdE8vxti49FCiwO67M2kywUZ8r2YjzR8DfeLl/HkBGnuxctxIZQoeC
	 RQ6r5j/iNV5ZdExedMD+3dkhhUtI0K0zaEQZfZsPuPNrm6+usMx7y+4Bj0RzDFjQTSsBY
	 AIvqOXIRxyk42sIxsBjtETgd4ITGeGH39gNzkMk0dxUtJH22OKjgCILUJ94cLXA4J7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hflYfPdt;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748C9606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 00:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748C9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hflYfPdt
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15dd124bbe7so4343065c88.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 16:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796258889; x=1796863689; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nMGLdgvY7ft+qBCPJu7Tv814XGFkdIsbYO7bx5o5g0k=;
        b=hflYfPdtT+TzgeP8+0Peeo964Dkr5+KJKCz8bMgfrAM9RatKQszaifkkSqBTTWDYsU
         An98AYzF+IZrKqw2KDU6+ufWrLiKtqrK0ruinTJnoII/dlzi0Rvh9KTw+FAlhXc/L055
         wqSuPB23EUhwtpk3alc/HJ8T7EDGzzOaFG+mvPoXrR3Rz/vBj7lyMxuxCY/mcOgVEse3
         RSkc+jq7lRDMCmML/RdTWPWU5OChQkUOxdza85x+7NbozODvAfO8niidwwXtkBD5XG/Y
         DWoMXBaqx3zDeqSJBQ/dvXdspW5phMqjQZLTkfoUHFIqdFWRebkTSlOmKjZQ+3nW+NEM
         ThQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258889; x=1796863689;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMGLdgvY7ft+qBCPJu7Tv814XGFkdIsbYO7bx5o5g0k=;
        b=WBMC2XgU2eTEm+6LIUIec/iEbXl29fCAwzak/hQRNVX4GFANZ9aiuRWAxjP5rFIqyj
         dPX1GKktC1iuZXlk4uJbMp7OkbnTFKnf/mmFFe+c0CZgEwGTusAwN1zUALkZzoniKYlr
         Diyjvu6enb6MKucH6f+ZOLLSm2es9vWQZfwxTs+3vhqTHz82gA/Cem7a3eljnZIfeKG7
         DX7x59KvYb7XzmOcW2t+Ezzgn7ZONjBZWsh1bfvZwnmzVRGUVRsBMm417iU1Wu/T/Jc4
         I+/D//aiNY/LxAZ72YNLA6fpK8HnHBw+suOMxVMrbsDqp7GgMvz4N0NmS+6KZx5F0VEU
         L99Q==
X-Gm-Message-State: APuU4Z9dCMEK3E2V5L3xwpdCWCEnrQ//cj6/7HXZs4vweczWSbqUyRdL
	nYrn1Zoq/YcMdPGkq9KES2jI0eHX6dSIoE/NUIIjO+yk6gncK5NUdADWfuSTtQ==
X-Gm-Gg: AZFdTZf4O9SCrhiN96WUSVdlDfCbAuPelZTYvmoF9CExqCDmXfFjOLHoAFz7kZv2FQI
	cYtOHL+O7hLXSYaKgqgpLcNtaQaZhT81z9Te49PlFAgPqunxrRqqx8LDJVx/gkRE+2Y0Mp7o7m3
	GWCN0ssEUTNURR9C6Ss6iy1cNva5tKDlfeX14Aep+RAWqLQmBgcQBBnITjHHXsg+9u1+bBUELJr
	WnO4Xaj2re6uKuavpANg5qpogfxOsd1DzPpENhyhfnueKtwgrVdPbIJ+HNgCKoU8oR3uWvQIz9H
	ZAGerPVQQCOJMAyiHT4mfZtumeU4fW4Nlyw1lWoIK93JA9+7Q2Dv68pjuVzeRwusmNyWms4mDcg
	BReDxtOywlt8ioLcPYX2mlSm3Bj6Z0opHNJxhdcFwDBrgGdS/aFoTneoeWf2bmtyvd6q5/p5V+F
	kvB3f0mUQSEeX5mMzyOl1ggsukbC+m9KftbXBVKzc9E7cF0M8g0+L7zwBdKpJKD0x53VRDqMJ+T
	GBs2rb8H3sWH2oi9h4akBi53p4+7yjP5bBLZ23A90Vc42VyKlaYugTnRZadT1lbR409ekn0PFER
	+y26/wDyQpmC7FLMKK6rHSHqkK/seNz45HDWI56H0hDu3xevbIXwCatKPOodIi/5O3sVWwrsLaU
	0rzA3i9k=
X-Received: by 2002:a05:7301:4718:b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-3856e63b224mr41285217eec.10.1796258889442;
        Wed, 02 Dec 2026 16:48:09 -0800 (PST)
Received: from ?IPV6:2a03:83e0:1151:15:18db:c1e7:4974:be38? ([2620:10d:c090:500::5:c9f5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm120258052eec.15.2026.12.02.16.48.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:48:09 -0800 (PST)
Message-ID: <0c045138-6598-4781-9cae-74ce855c3936@gmail.com>
Date: Wed, 2 Dec 2026 16:48:08 -0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v4] net: mlx5: Allow police as the last action of
 a TC rule
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
References: <20261201212455.2836814-1-mohsin.bashr@gmail.com>
 <sashiko-outbox-246641@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <sashiko-outbox-246641@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/2/26 1:25 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net/mlx5e: miscompiled skipped actions in
>    police_act_can_offload_jump()
> --
> 
> commit ca98fcfa7fb19e6a3e27e9587d032f9f75c3bf2b
> Author: Mohsin Bashir <hmohsin@meta.com>
> 
> net: mlx5: Allow police as the last action of a TC rule
> 
> This commit updates mlx5 TC police action offloading to allow police as the
> last action in a flow, handle ok and terminal pipe branch controls as
> accept, and validate police jump targets.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c
>> index 1bd1c94fb9776..1e6babff8b2b7 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c
>> @@ -37,6 +37,52 @@ static int police_act_validate(const struct flow_action_entry *act,
>>   	return 0;
>>   }
>>   
>> +static bool
>> +police_act_can_offload_jump(struct mlx5e_tc_act_parse_state *parse_state,
>> +			    const struct flow_action_entry *act,
>> +			    int act_index, u32 target)
>> +{
>> +	const struct flow_action *flow_action = parse_state->flow_action;
>> +	struct netlink_ext_ack *extack = parse_state->extack;
>> +	const struct flow_action_entry *prev, *entry;
>> +	u32 i;
>> +
>> +	if (act_index) {
>> +		NL_SET_ERR_MSG_MOD(extack,
>> +				   "Jump is only supported when police is the first action");
>> +		return false;
>> +	}
>> +
>> +	if (!target || target >= flow_action->num_entries) {
>> +		NL_SET_ERR_MSG_MOD(extack, "Jump target must be a later action");
>> +		return false;
>> +	}
>> +
>> +	prev = act;
>> +	for (i = 1; i <= target; i++) {
>> +		entry = &flow_action->entries[i];
>> +
>> +		if (i < target &&
>> +		    (entry->id == FLOW_ACTION_MANGLE ||
>> +		     entry->id == FLOW_ACTION_ADD ||
>> +		     entry->id == FLOW_ACTION_POLICE)) {
>> +			NL_SET_ERR_MSG_MOD(extack,
>> +					   "Jump over a pedit or police action is not supported");
>> +			return false;
>> +		}
> 
> [Severity: Medium]
> Can police_act_can_offload_jump() allow skipped action sequences that
> dec_jump_count() and parse_tc_actions() miscompile into hardware rules?
> 
> dec_jump_count() only sets jump_state->jump_target and checks
> tc_act->is_terminating_action when --jump_state->jump_count == 1:
> 
> drivers/net/ethernet/mellanox/mlx5/core/en_tc.c:dec_jump_count() {
> 	...
> 	/* nothing to do for intermediate actions */
> 	if (--jump_state->jump_count > 1)
> 		return;
> 
> 	if (jump_state->jump_count == 1) { /* last action in the jump action list */
> 
> 		/* create a new attribute after this action */
> 		jump_state->jump_target = true;
> 
> 		if (tc_act->is_terminating_action) { /* the branch ends here */
> 			attr->flags |= MLX5_ATTR_FLAG_TERMINATING;
> 			attr->action |= MLX5_FLOW_CONTEXT_ACTION_COUNT;
> 		} else { /* the branch continues executing the rest of the actions */
> 			struct mlx5e_post_act *post_act;
> 
> 			attr->action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
> 			post_act = get_post_action(priv);
> 			attr->dest_ft = mlx5e_tc_post_act_get_ft(post_act);
> 		}
> 	...
> }
> 
> When target >= 3, parse_tc_actions() merges all non-multi-table skipped
> actions in 1 <= i < target into a single mlx5_flow_attr.  If an earlier
> skipped action is terminating (for example, conform-exceed pipe / jump 3
> followed by redirect eth1 and ok), TC software stops at entries[1], whereas
> merging entries[2] into the same attr sets MLX5_ATTR_FLAG_ACCEPT or
> combines incompatible actions (such as drop and ok) that fail in
> verify_attr_actions().
> 
> Even when target == 2, several allowed skipped actions do not work with
> the jump split in parse_tc_actions():
> - FLOW_ACTION_TRAP has is_terminating_action == false on mlx5e_tc_act_trap,
>    so dec_jump_count() overwrites attr->dest_ft (slow_fdb) with post_act->ft
>    and chains the trap rule into the jump target instead of trapping to the
>    CPU.
> - Actions that only record state in parse_state (such as
>    FLOW_ACTION_TUNNEL_ENCAP, FLOW_ACTION_TUNNEL_DECAP, FLOW_ACTION_MPLS_PUSH,
>    FLOW_ACTION_PTYPE, FLOW_ACTION_VLAN_PUSH_ETH and FLOW_ACTION_VLAN_POP_ETH)
>    leave their parse_state flags set across the jump_target split because
>    parse_tc_actions() only resets parse_state->if_count = 0, applying the
>    skipped action to the jump target attribute.
> - Any skipped action with is_terminating_action == false does not get
>    MLX5_FLOW_CONTEXT_ACTION_COUNT in dec_jump_count(), so
>    mlx5e_tc_act_stats_add_flow() attaches the jump target's counter to the
>    skipped action's cookie and counts packets that jumped over it.
> 

These rules are offloaded the same way today. This patch only rejects 
more of them. The skipped actions also only run when the other police 
result is pipe.

v3 limited the skipped actions to all drop or all ok, and I dropped that 
in v4 based on feedback on v3: 
https://lore.kernel.org/all/20261124220251.776944-1-mohsin.bashr@gmail.com/
