Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626626;
	b=IuUMSyGOONz3a1M8TMZiJiFKhpP/eBxk4NyViC2/JI8l/X+8fgkuSuA4WSjdKSfxSvcV
	 kNL6xMY66STcjaB13vTTtrLNLQP6ACf+l0K5cIgpywm5qAHnoM5ZMFmSz4ADteY2UhPMD
	 1WcCnv9C61fd9JaUeI1I8Q3Ppr4CLO19fn8oL1Bqn5f0Q9Vyucnujhzq+GLG70hnYPnmy
	 iJEmLypsLi+tIOIu9uFj38wW44h4Ss8/D8C9aq9bzF/6D7jVmW9gvov7vjL4I2KgIvf8b
	 f0groBjD3JySvM/Pj+3FSem5/sxkmq/+6puz04TvjzFirYP6SukUzm57gSzSQEBh/Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626626;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=9TD9IaWTMbY4yY3DFqxbbQDTAIfSgUXKivC6VR2nGz8=;
	b=P5v2U0tAmD7PqY5xxpCxVxBcQlH7GscUV8l7cvKTsq31vA1sB3SA9dOQleWzTu+EFKlf
	 WQ+ysUGj0TwPxGxTRm4NoVjuNquOSF5sQ8ldt6envbtnQyI9RL6bAFtitaZl8Q/e/DL5C
	 KRZrEHjgtsyRCtzKMQH1Tx8s+EXkG84GhZS1bf0uJiZw62t+43+CTrynd8dGNHFrAs8tT
	 KZI9mfziwcbJYR7Ib6EtO9OaL/qLJVZrZSe2dXN6S1nWsW3/gP0Rfe/17TFVbK8eetrDm
	 zsT33nvZUEjGLZi76uDRcESoIHZsEpKALrOJKElJFHge6C62A0SZSpvj5mMIEMZovOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D96A606A333
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 06:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D96A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.102])
	by gateway (Coremail) with SMTP id _____8AxqLW7WBZrx1QmAA--.677S3;
	Mon, 07 Dec 2026 14:56:59 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxPs+5WBZrLCU6AA--.47828S2;
	Mon, 07 Dec 2026 14:56:59 +0800 (CST)
Message-ID: <54c2717f-9ce1-4e3e-9ab6-f1c8d6066148@loongson.cn>
Date: Mon, 7 Dec 2026 14:54:06 +0800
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
Subject: Re: [PATCH v4] tpm: loongson: bound the response by the DMA window
To: sashiko-reviews@lists.linux.dev, Fang Xieyan <fangxy@xiaopeng.com>,
 Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Lee Jones <lee@kernel.org>,
 Huacai Chen <chenhuacai@kernel.org>, Yinggang Gu <guyinggang@loongson.cn>,
 linux-crypto@vger.kernel.org, Lin Qiaojie <linqj@xiaopeng.com>
References: <20261204155246.60786-1-fangxy@xiaopeng.com>
 <sashiko-outbox-250162@kernel.org>
Content-Language: en-US
From: Qunqin Zhao <zhaoqunqin@loongson.cn>
In-Reply-To: <sashiko-outbox-250162@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxPs+5WBZrLCU6AA--.47828S2
X-CM-SenderInfo: 52kd01pxqtx0o6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoW7WFy5ury7tryDuryDCw45Arc_yoW8uw48pF
	ZIka15CrWUGr1jyrnxAr45u3yavF93Xa4jgFZxJw18WF98AwnYqryrKFW7W3y7urs3Gr1q
	vF95Ww18uF1kuwcCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv
	67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64
	vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8G
	jcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2I
	x0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK
	8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I
	0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jUsqXUUUUU=


在 2026/12/5 00:10, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] tpm: loongson: untested firmware ABI change in
>   tpm_loongson_probe()
> --
>
> commit 4578f644ae7983bb4262bd7e41b5d35fe9618363
> Author: Fang Xieyan <fangxy@xiaopeng.com>
>
> tpm: loongson: bound the response by the DMA window
>
> This commit bounds the response length read by tpm_loongson_recv() against
> the engine's DMA buffer size using READ_ONCE(), and writes buffer_size into
> the first reserved word of struct tpm_loongson_cmd during
> tpm_loongson_probe().
>
>> diff --git a/drivers/char/tpm/tpm_loongson.c b/drivers/char/tpm/tpm_loongson.c
>> index 9e50250763d16..59f3947bec5d5 100644
>> --- a/drivers/char/tpm/tpm_loongson.c
>> +++ b/drivers/char/tpm/tpm_loongson.c
>> @@ -12,20 +12,22 @@ struct tpm_loongson_cmd {
>>  	u32 cmd_id;
>>  	u32 data_off;
>>  	u32 data_len;
>> -	u32 pad[5];
>> +	u32 buffer_size;
>> +	u32 pad[4];
>>  };
> [ ... ]
>
>> @@ -61,6 +63,7 @@ static int tpm_loongson_probe(struct platform_device *pdev)
>>  	cmd = tpm_engine->command;
>>  	cmd->cmd_id = SE_CMD_TPM;
>>  	cmd->data_off = tpm_engine->buffer_off;
>> +	cmd->buffer_size = tpm_engine->buffer_size;
> [Severity: Medium]
> Can writing a non-zero value to cmd->buffer_size break deployed Security
> Engine firmware that expects reserved words in struct tpm_loongson_cmd to
> be zero?

Existing firmware ignores the reserved words.

Thanks,

Qunqin.

>
> loongson_se_probe() allocates the shared DMA region with
> dmam_alloc_coherent(), so this word was previously always zero and no
> firmware version check guards it.  If existing firmware rejects non-zero
> reserved fields, TPM command execution will break on existing platforms.
>
> Because tpm_loongson_recv() already prevents the out-of-bounds read on the
> host side without cmd->buffer_size, and this patch targets stable without
> hardware testing, splitting the cmd->buffer_size change into a separate
> patch tested against deployed firmware would avoid that regression risk.
>

