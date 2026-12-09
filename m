Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824353;
	b=zON0azKYJ7lx4lwrhW445IYRNWl51pZsPZWoE8mrd2gYNG9nI4xLboINmBvDDKtQ8AH2
	 54PvY0GMdaQfEtSYb1hdKaHv/Nd0X2X8RiVYXqBl4oL5EW1dzmr1d03dop7AQD18QmP8O
	 pqZlmvhbV2mW/ipPbw3gfpKWUWnDqIrnXq/Ot0bYkdEFZUtqfTIHgCs14caK/g2/CkHGW
	 mvPnouU3iOkHBuzLNdFpkmy1mLIp4RMse54pM34XNcRo2SumP7eKfqMZ9IEJdDmiE9CqZ
	 6J/3L/4LezR0ExNPUvkn0nmQm/NbWOiq5CgVoi04NdMmTL7U4I0YCpWHEByjz6+xcsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824353;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=OABMI5rMUNYgTAndOO6A11Bg+DFiHDZkhhzmDcoiiDg=;
	b=mH0EEK/wDcMAUMlDAtc7zP/Ub9AYJ75yVs230V/vIAtZV/wydCbkc7ObTuhG3vYM/GBm
	 MUZBnNm0JH800fNY8TdWpndEjPx+zpAO6esvFYwwel4ZMOpiptyRTTRm2q/PFTMmWF5Vi
	 GB6jSeib+IXyTC+lyHnZYawT7sMOhFVCI+JPMbTk+SJBVJAqq5SCu3rtAZw+aUULzcrhE
	 KMf2nE2gnNMIpgS6vTx1lC+jE6G3nQGcjN1fsUJ23bJQFsUrf/JqVaBRcVllzEvNjjoHq
	 dPzQfSVyjsK5J0f19C+Tfv11WEB6TIylc3B9V1FbTLIKkhm+GcGuD0a/epDm4pVeMrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Rq+UUDKH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ShwE82hv;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WHE28zgO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JxhePVHR;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A70606A335
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 13:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A70606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Rq+UUDKH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ShwE82hv;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WHE28zgO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JxhePVHR
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AEC501FD76;
	Wed,  9 Dec 2026 13:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796824350; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OABMI5rMUNYgTAndOO6A11Bg+DFiHDZkhhzmDcoiiDg=;
	b=Rq+UUDKHg2sQL64SeG37gAPwB2TWSQhVPrTmnewI076QbdnqB2ornOYUuExFwKfvIHBN3/
	+8jwOe8VIY+T2EeHijk4lJdhUMZH6iusRmCB43ZJf2w1SDX12pdUFsCyb607vnoy6j3ze/
	HlnTCLiACQaEJrG4PqAODLV/YJ4ayRA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796824350;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OABMI5rMUNYgTAndOO6A11Bg+DFiHDZkhhzmDcoiiDg=;
	b=ShwE82hvOCYqLBx4HzL/5z2t8sTHQkkx2dyHWhOiHKPLVr+gkRAiWfxF/gZqIFsC5iJaMA
	SXKIrohfm8AMY2Dg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=WHE28zgO;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=JxhePVHR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796824348; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OABMI5rMUNYgTAndOO6A11Bg+DFiHDZkhhzmDcoiiDg=;
	b=WHE28zgOWWyr+y09IyRLHS43kr3VVP5MrJRLjVX5LV9cmz5O2RNk/0Jerq6EucyisATUqc
	hthb/Qay4a+n5MZnwctT0FE5daV+J5CNE2zMK6TUtTQw02UoJUldhuccKWxYVVzbJu0+Yq
	7MfT3YLJbot0s9LG4aHC3A7yFNrITO4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796824348;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OABMI5rMUNYgTAndOO6A11Bg+DFiHDZkhhzmDcoiiDg=;
	b=JxhePVHRv8vXYTca0UeLUNI5ruA70rPwrfqV7aA4C56mzGRVHthkB00Vkj1ec/o8HTsBGx
	M4fWuid7LzGYsDAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 62AA5134C6;
	Wed,  9 Dec 2026 13:52:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id JAqfDxxdGWt7GQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 09 Dec 2026 13:52:28 +0000
Message-ID: <b9afd34d-c4a0-4aed-823e-229c4160b430@suse.de>
Date: Wed, 9 Dec 2026 14:52:27 +0100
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
Subject: Re: [PATCH v8 12/15] nvme-auth: wait for authentication to finish
 when changing keys
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-12-78b559207d47@kernel.org>
 <sashiko-outbox-256500@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256500@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: AEC501FD76
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[grimberg.me:email,suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.50

On 12/8/26 1:46 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvme-auth: missing key_put() in nvme_auth_extract_key() leaks
>    key ref
> - [Low] nvme: missing Fixes trailer for commit f50fff73d620
> --
> 
> commit 921cf529eec9aaea232679ad63b6284c0f70b221
> Author: Hannes Reinecke <hare@kernel.org>
> 
>> nvme-auth: wait for authentication to finish when changing keys
>>
>> When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
>> to complete on all queues. Otherwise the user might change the keys while
>> authentication is in progress, causing the authentication to fail and
>> I/O to be interrupted.
>>
>> Signed-off-by: Hannes Reinecke <hare@kernel.org>
>> Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
> 
> [Severity: Low]
> This looks like a bug fix for concurrent key updates during
> re-authentication.  Should this include:
> 
>    Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
> 
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index 768e167cb283c..47e36e1f37c6e 100644
>> --- a/drivers/nvme/host/sysfs.c
>> +++ b/drivers/nvme/host/sysfs.c
>> @@ -892,7 +892,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
>>   	/* Start re-authentication */
>>   	dev_info(ctrl->device, "re-authenticating controller\n");
>>   	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
>> -
>> +	flush_work(&ctrl->dhchap_auth_work);
>>   	return count;
>>   }
> 
> [Severity: Medium]
> Does nvme_auth_extract_key(), called earlier in dhchap_secret_store() and
> dhchap_ctrl_secret_store(), leak a struct key reference when validation fails?
> 
> drivers/nvme/common/auth.c:nvme_auth_extract_key() {
>      ...
> 	if (!kstrtos32(input, 0, &key_serial) && key_serial > 0) {
> 		key = key_lookup(key_serial);
> 		if (!IS_ERR(key)) {
> 			if (!nvme_dhchap_validate_key(key)) {
> 				*generated = false;
> 				return key;
> 			}
> 		}
> 	}
> 	/* Check if @input is a key description */
> 	key = nvme_dhchap_psk_lookup(input);
>      ...
> }
> 
> In commit "nvme-auth: allow to specify the key by key serial", key_lookup()
> acquires a usage reference on key, and nvme_dhchap_validate_key() does not
> release it on error.
> 
> When an administrator writes a valid positive key serial for a non-dhchap or
> revoked key, key is overwritten by nvme_dhchap_psk_lookup(), leaking the
> reference and pinning the key in memory.  Calling key_put(key) when
> validation fails would avoid the leak.
> 
Fixed with the next update.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
