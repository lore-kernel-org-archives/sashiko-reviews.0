Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498145;
	b=gPqhupwc10nhmieom+eAtWNnoV69D/quc+jSo0qjwm/5Ve074yxA2NxhU9uBIkihVPli
	 UumAAd8jKTrTyAO7yuj0JZddLuxEkn+9YsKOJlgHqHhhZm1adudTJ2Mog6ZxfS/jdKuPl
	 CRwXGkNvuS87hFUTz2pLjS1WuNAb70ECwY18I/JMgIyzh5iqbvqkrlpAxsmC07dm7HOEk
	 KDhdmXvNF0jKOEhu9Po0Sl3/pE6n7Kb7gxonK52OWulyWqyHDginG0/0aclBdVOlXzSFS
	 oom+f+mVIScZdGAWVpA6zuP2TDt+QOt7gCx1+UfbbmgrbSw6Z0YXBXAOjyDRX38ltlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498145;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=H3S9dSricXWXBm2o9D4GKvAhI0NtVGcrvxcqbuNPjKo=;
	b=lS5EFACtGvpkdxKYNnnaZgOf+VjiYuZYJtJMfBYD5iLLtMj5zmhwqRFdCHUMeH9k9uMJ
	 xd8Skktzs5luMxFOfB2UpK3PxEtw4XyrWHXPqyIx/MF17nYLN8k02uFGo3i9yJegDFuZ1
	 SSNx8ixZ5T9r5YkO6QcSWk6kO9ZrUMhmizY5pcBS+aky04Dbi1Z9tfVOX0LJxJ+5heneQ
	 1pMCcxp1ZHBrM7B9g4zqyPQV+zgUE3+sRTNh5rqYxEi25WZ1r9aU++qaNCwRgF44JS2ey
	 ocfZpMZQ+564gZukaoSb359gH9m/f8dIoZnDE8vkgVU6eJ8GhW/iE5aNcK305x33Ayw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="0/FyKAOs";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=i6uozr6S;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="0/FyKAOs";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=i6uozr6S;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAB8606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DAB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0/FyKAOs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=i6uozr6S;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0/FyKAOs;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=i6uozr6S
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3380221FBB;
	Thu, 17 Dec 2026 09:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498138; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H3S9dSricXWXBm2o9D4GKvAhI0NtVGcrvxcqbuNPjKo=;
	b=0/FyKAOsPGlI7fuTF7hIKZNbPgyZ76U+p2JC19d3iAqxwnjIgsepcPPIE1G6jjGWC0Nx+b
	ZNbM7Xb4jzNYtky8y0M17PMOMsH3Ylrftst5DvmygFLiYG7PDsjNXQm+CW4a9TTeZt8ETo
	BdZdRrsgKCZayWWxDXWzx/y8kf/EQrM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498138;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H3S9dSricXWXBm2o9D4GKvAhI0NtVGcrvxcqbuNPjKo=;
	b=i6uozr6Sjs+duflvzsXb/ot3zr03CZ579l4MuPZUAdwzT8oKQJsN+FRmFOJ7OGryrWwy0I
	1XSIr1ZLadqF18Cw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="0/FyKAOs";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=i6uozr6S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498138; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H3S9dSricXWXBm2o9D4GKvAhI0NtVGcrvxcqbuNPjKo=;
	b=0/FyKAOsPGlI7fuTF7hIKZNbPgyZ76U+p2JC19d3iAqxwnjIgsepcPPIE1G6jjGWC0Nx+b
	ZNbM7Xb4jzNYtky8y0M17PMOMsH3Ylrftst5DvmygFLiYG7PDsjNXQm+CW4a9TTeZt8ETo
	BdZdRrsgKCZayWWxDXWzx/y8kf/EQrM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498138;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H3S9dSricXWXBm2o9D4GKvAhI0NtVGcrvxcqbuNPjKo=;
	b=i6uozr6Sjs+duflvzsXb/ot3zr03CZ579l4MuPZUAdwzT8oKQJsN+FRmFOJ7OGryrWwy0I
	1XSIr1ZLadqF18Cw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id ACA9313408;
	Thu, 17 Dec 2026 09:02:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id cskkIhelI2u7QQAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 17 Dec 2026 09:02:15 +0000
Message-ID: <1d6f2a37-7088-4652-9e15-eb557cfa039e@suse.de>
Date: Thu, 17 Dec 2026 10:02:11 +0100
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
Subject: Re: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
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
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-5-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273534@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273534@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_TWELVE(0.00)[17];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim,suse.de:email];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 3380221FBB
X-Spam-Flag: NO

On 12/16/26 5:49 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme-auth: unsynchronized key update and flush_work() in
>    sysfs secret stores
> --
> 
> commit 94a1423f249b596dc83ba53b78d4ac2631b4af67
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: wait for authentication to finish when changing keys
> 
> This commit adds flush_work(&ctrl->dhchap_auth_work) to
> dhchap_secret_store() and dhchap_ctrl_secret_store() so sysfs key
> updates wait for the queued authentication work to finish.
> 
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index 35f871e3e0c0a..45aeb858bb23a 100644
>> --- a/drivers/nvme/host/sysfs.c
>> +++ b/drivers/nvme/host/sysfs.c
>> @@ -865,6 +865,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
>>   	/* Start re-authentication */
>>   	dev_info(ctrl->device, "re-authenticating controller\n");
>>   	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
>> +	flush_work(&ctrl->dhchap_auth_work);
>>   
>>   	return count;
>>   }
>> @@ -922,6 +923,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>>   	/* Start re-authentication */
>>   	dev_info(ctrl->device, "re-authenticating controller\n");
>>   	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
>> +	flush_work(&ctrl->dhchap_auth_work);
>>   
>>   	return count;
>>   }
> 
> [Severity: Medium]
> Can concurrent writes to dhchap_secret and dhchap_ctrl_secret still
> mutate keys mid-authentication or cause flush_work() to return before
> authentication runs?
> 
> kernfs only serializes writes per open file descriptor, and
> ctrl->dhchap_auth_mutex is only held around the key pointer update and
> briefly inside nvme_queue_auth_work().  Nothing serializes the full
> nvme_auth_stop(), key update, queue_work(), and flush_work() sequence:
> 
> CPU0                              CPU1
> dhchap_secret_store()
>    update ctrl->host_key
>    queue_work(..., &ctrl->dhchap_auth_work)
>                                    dhchap_ctrl_secret_store()
>                                      nvme_auth_stop(ctrl)
>                                        cancel_work_sync(...)  <-- cancels
>    flush_work(&ctrl->dhchap_auth_work)  <-- returns early
> 
> If CPU1 then fails nvme_auth_parse_key(), re-authentication never runs.
> Even if both writers pass nvme_auth_stop() (or __nvme_complete_rq()
> queues ctrl->dhchap_auth_work on NVME_SC_AUTH_REQUIRED), one store can
> swap a key mid-authentication, failing auth and interrupting I/O.
> 
> Later commit "nvme: parse dhchap keys during option parsing" drops
> nvme_auth_stop() from both handlers, removing the cancellation race, but
> still allows concurrent key updates during active authentication.
> 
> Serializing key replacement, queue_work(), and flush_work() with a
> dedicated mutex (distinct from ctrl->dhchap_auth_mutex to avoid
> deadlocking with nvme_queue_auth_work()) would close this race.
> 

Moved the 'nvme_auth_stop()' to after the key parsing as then
no error can occur between 'nvme_auth_stop()' and 'flush_work'.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
