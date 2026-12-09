Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816372;
	b=IfmtZ5WRz+1RNPpiRo2MScoipVzRk3PnV8gKD/W2V70OPNzNVL78LBxdHQFbzulpAtgT
	 Cbl34q7ZTE5uKnnncIhsTdOcTisiWJWh0Bhjfu0sQ19xn08wNzI/3WJjXizKlO7J/yabi
	 rl63eHzZZMkFDRMMpyJFtale5cG0j3I+I+rLfLDx8QVy8RC2OkPCLqCxHW9TH/Ut4Nsvl
	 a2nj57Hxt/k1cAxXqOjxCUQznwc84qYmvxLGicxw20ihSzYP0Gp7LforfYMuPvZjEVApc
	 Z6ROM+s4fld5ML86f3n8X2k8pYzPuVVClpO4qgbCEgnmB+jSzUMdfRhVCKRiuAGLVQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IaoIvE6CL/PCWb/pbPThtYDA6gPJvURKx1aahp1sKkQ=;
	b=ASXysEkI6kIJ+uXGaH23cMjl0gYN6GjIx4O8fq4r+EWgVoKqCP8/WEWLnMdhDxFRlcAJ
	 ndz2GepNgPVbUZX1eah0BMJz6LpWcl5QfXoMssQw4jQmNUw4rKoCfWlNj9lit6ni4RX+t
	 w8fwPJdZq7zmtr0kpGmQ6UCiYme7jCVoqtOhkC73piDp1Ma55qZzKPNsGSPAPbubauDEY
	 +FPjW3SxS/FSW64Hm1uOtzW7fawV0apVKYhk0eNRU4tadle6OfWEOeZLF20DqW9Xn3Drj
	 oVPXFTGYjHHUxTUgxinN8NapUh4ltIWMxA7iAmpp5Q33Kh9lZ9T91ShKalQL8cfeQmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pf1OQ5CW;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EE6606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52EE6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pf1OQ5CW
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so5050285e9.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 03:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796816371; x=1797421171; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IaoIvE6CL/PCWb/pbPThtYDA6gPJvURKx1aahp1sKkQ=;
        b=Pf1OQ5CWRwtDxXG3+cPFPpB+R5VjucmOZFacpQgmx0ErXO8G032nLXfkuZmIsT5ChQ
         m/DUPXeG6HbFXrgIx86Y/qnxu02KbXqm9yLQT/uglxpOB7EQV7I0H2SoDnz/IJRUrLC9
         LOMKJ7wgNiHndDA/6p1ADBNfSQkg1XoMaqGmUzXjO/hXW1wWNTjrzooox3Np00liLKTJ
         VmVV9oAlerRpDcLNKNK1oR7jJ79KNFsSJrRiaJ+m5RDgZbyzERlPlprICbBCJg5WwEgT
         C1OGyVatHmWzC7OBye7XKY3qqcWJKjf9yExactktxxrJbKldVjV0WRSKvVZVwtB3WdvA
         7G/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816371; x=1797421171;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IaoIvE6CL/PCWb/pbPThtYDA6gPJvURKx1aahp1sKkQ=;
        b=rrkmFNOBR8FPObeVPNkBK3F6jNEUjR8lATLq5H42QQtuCr3Ec66oTuN4GpJ7skg3Pk
         DT9n0MQGM/7UdXal7+Zt/KYgGGJTGKPaOLiffOJr69psBhh5F2APYIaDlFewVfJ39GET
         5RK7xCym/mne9gBNKcL2FRb9coelBrPWNP24T0B3Dwsmc8+wXGbFpG9AMWuBfacQ2Eyp
         USOWAXHPI3vnCB1r9dmoabHIZDzp9nyPYoJ4671j2whrE6bQg18c+Fwc9mqZRaY64cJ4
         3/dwlJnpCIPS4S2nlzIJiWQ2gyY6BiydOshIILeaJ9dyHbY8KMNf6OK0GH/BPM2ilc5d
         j8bA==
X-Gm-Message-State: APuU4Z+69yLgPfqUB54R5+7RGJ2hGoCCUu1l4/CrnyO0HHI1S8xTFi1G
	vacTwDWoCbInUlKuD5BFH9078Kh8yBzw9QEPfBlG3bl4zQRkhkKPQ92B9CXxQqHOg/M=
X-Gm-Gg: AZFdTZfRu7FXQcPN54k3iWsLGSjn6nUAAGfq5EDnh4a2b6OPbxH9IlyC74manJSCRUq
	fqLpgKn5ntfWF3Hdhj28MptMgPIF+g2u0nV/g6Ii9h0gXpqWW4B96rHrQ0fUteF7dxZCKsv92ZL
	x9Q4WLyk5Yy1moD8z5bZYYWDq1kn5NTmhlnimqRhqNMoZ2XdtSca8P4hQlIBq4TlDGaw6QNRxRD
	vNczCqgnUMZONpFKku4Vwj3m+XdAvBdPWYnycuAw2+6Mrx8RKo1qkcawOjDYPTOolpBDa6A4XpP
	BDN1cN3DjJXyIhUYn6MLgBhbIVandiCEo6nDn2EOh8ZceeJNWzjG9AkqIQvCy9MnLfq7SNkrBQU
	Bvdfd8/hWC83UEgXnx+6Zl/2hNn3RXDh8syfMnpG2nocL85S+2jUs3FbQr1pGGJIuJE5JRlvayd
	WGlyPSuuibh1J2wYyBx5olWPAtaGhNofl0X0PR8gp21Srzq34L52lOKVYuBRfgkWN1SbUozuayz
	vATa2/Q66bBDbPBXOvXoUqcVku8cy7v80zCbRZlY2DqZeCPAMnj0PBh+5vjxdzIebuLAefHw6zh
	/46UzbMtcQd01VniTHW5yNyDB3g4gztRid6MmtGeEwvJ9PMDz7D1B0DsFtTwT1ZUys2cvFs=
X-Received: by 2002:a05:600c:3489:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bc0ecc557dmr39271345e9.2.1796816370731;
        Wed, 09 Dec 2026 03:39:30 -0800 (PST)
Received: from ?IPV6:2001:a61:1390:4f01:37b7:f55f:9186:f9dd? ([2001:a61:1390:4f01:37b7:f55f:9186:f9dd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm5669273f8f.42.2026.12.09.03.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:39:30 -0800 (PST)
Message-ID: <a784585a-c166-4c52-b934-d39315d94ab1@suse.com>
Date: Wed, 9 Dec 2026 12:39:29 +0100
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
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Mateusz Sikora <ms1qaz@gmail.com>, Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org,
 Alan Stern <stern@rowland.harvard.edu>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
References: <20261208160626.17200-1-ms1qaz@gmail.com>
 <20261208160626.17200-2-ms1qaz@gmail.com> <sashiko-outbox-257026@kernel.org>
 <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
 <CAJVRaEX+4MJqAnQfQo3ketdUtaPvSSMXWo5MaEnWMHAPOjD2dQ@mail.gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CAJVRaEX+4MJqAnQfQo3ketdUtaPvSSMXWo5MaEnWMHAPOjD2dQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 09.12.26 12:02, Mateusz Sikora wrote:
> On Wed, Dec 09, 2026 at 11:33:47AM +0100, Oliver Neukum wrote:
>> On 08.12.26 17:28, sashiko-bot@kernel.org wrote:
>>> Does calling usb_kill_urb() here repeat the blocking, memory barrier, and
>>> usb_hcd_unlink_urb() work already done by the first two loops?
>>
>> Yes, but it also waits for the completion handlers to finish. Hence it
>> cannot be left out.
> 
> The wait on use_count covers that as well: __usb_hcd_giveback_urb()
> decrements use_count only after urb->complete() has returned, which is
> what usb_kill_urb() relies on too.

Exactly.

> The helper is in drivers/usb/core/urb.c, next to usb_kill_urb(), which
> waits in the same way, so no driver would touch use_count. But the
> second unlink only costs a lock round trip per urb when stopping them,
> so I'm happy to keep usb_kill_urb() there if you prefer.
Well, we have a helper for an aggregate operation. That should
not rely on interna. Now, you could write a helper for that wait as well.
In fact, probably you should. If we centralize an operation, it should
be as good as we can make it.

	Regards
		Oliver

