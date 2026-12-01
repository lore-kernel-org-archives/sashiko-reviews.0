Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114984;
	b=USn99S8P9+V7LOppdshYYKJiJ5jF/EO/BaKFyMEn5kgCfwadFGHsehBkUEMM4xn2PbyN
	 PMqSynZ3++I9AJ7bPisyNzSX9Z9DTyq4nv6HKg8IuiBfDQxQTy6J5mwdatYMQ3vGwUdfR
	 8k63q4uYJa2KL+07/fsiIFN/WFv3/k9ttm/8nVdXAYptkVjse0VGyPsPy3KW8KumbfD6X
	 K299XAykJwgbgC5wavqmf3x6d/0Nz15XLcghFV8NQAWpj28y1Bx3pRGMDxorZDqRp54GK
	 rgIUG5LoKay1V2OmB44tNqJNz8d72DFh4kT5TcGFfQ3EwOKcSAWu4AQi45VAtGoClzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
	b=YYCzT74qTYg1V2mDpHjBhm+pJh/a9dszWIvX1wVhVvIGjkeOMO+/SilbrjULq2misWlW
	 FO7DhyFNIBwXns39OxtTdMnu5ZelTwyOWGJx5qX6RXNzBl0FBjtt7TSuKQYT2uCFi1HPn
	 pHK2V6ISWSe2OdyGLAuG2d1AKPRi0bieI707QKrB8x27AqTcPNVddv8Nm6OeV2/DCtExI
	 b5T9o+kfktdrzc2usJrwQm0mTDtqMcWfMn/wJMFxcb/f1n3ZAOKlwqb8dVFfxS8y1BdVZ
	 bvcBL5BL4LSq+JlZiSZBLneDuV//Zpnxv/Klr9NpzPrM1tVlhkjEbdaSEDTvHIjYjhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=WwmDSuy7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DFA606A325
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 08:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2DFA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=WwmDSuy7
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5126505cb3so1542350666b.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 00:49:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114982; cv=none;
        d=google.com; s=arc-20260327;
        b=VqKrR0vKdh124qV2rgKtjOrPKWXJycddLLaP9GR4gvE7vTMZqsuYaYIQnERRy/DAek
         8UxsXJyl5Y5ATQ7IDfk89FuUKcJE0qf+FKbAqgxI0r0bUDU6Evp3+DP2wXPBWfUgFoej
         SQp6ldCYt9T8Tu8n+JbbKTWfOe5Sj3O+gXVGpC0aPsxtRZ+ag/nv2QwZUxvOrawIpiNh
         fjlGy0d8ck1PVpWxWhaqA5PcSWTbIzJ5hn1R4s3NU1pmSEYXtuPkBc/QeQez8lecLiNb
         ApoHjfnBZGSzBhTttgAdKRByElV1AJ8CVb+e8oFao/JQityjb2jPWmZuQQF6fnkJVFUu
         QSKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
        fh=N9Z87eG/HzL8ti0cgBStMTEqiW810YfndzyMugtMrHs=;
        b=J3gDEo/kTtSrcU2Sd8JZyxXyWPU8y4HSdL0UQsjwwfVJbIIQYC0LkOBmNTgSWVfVD1
         dnnCSfTleqKR+ydXR7JyK/WBDYiX4VnpstL/cE4mAgQGpsn+e2+u+xj0ehtkzNV9j2x7
         YRcGRBtk+HPPyK7xEFA66lbu9jWm+eA9pmoWf5+LZBNuAQl3l8JsqqOMe+5ykkrjZrki
         b+L6CQEqUZePX0ODsI0tMdsmg6kau7U7F6dOLp9mKnGGzANdFUtuo8oCEchIoY8pHzIf
         iAKbTAWuqYY5IYbkd3F+dBAVvdqilHD6ybxEQcyocOW7Z2n4QNEZpWuRF6azOodbJP2B
         Hg+A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796114982; x=1796719782; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
        b=WwmDSuy7x0Cy8gqUDFF93OAuRhU5pmZokfuI+YifB1GaACGEF69Zba/jy1Bkmx7Vs/
         +MsG2E/IbZqDkTZpD7vPeG7x45U/5VZRYfhdIYw2oVwjOFAeIkzswYC9feZqmdVhrV8J
         1R+u0RPC4oAiM+HVYs29wEOzPOwP7UN3eXII7gW+iCil6ohs09qRhBplGMUpd3kmJHjU
         p3CS+wLMIUzeAAfqjaRCofFJDDBnNn+bPGs7/MLD08IzQjHVs0ep5PvFt4aVY49AMQn2
         Jf2dxks7jpJR0SEZ9nAADE8ddwKTqtppVPwbJFjgFdSBryWfUujdHgk4fkeFeO1iFQ8h
         MLPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114982; x=1796719782;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
        b=oA12zEaSOXFTny5Oh6KDn/BLHYx0mj96uEEAJf7vS8I/58NbT2qkOIgwYfRpD8Tnge
         O0ZqK2pN37y8OW+JFdc4EOZiXO+6yHlgmPDk5VjXfHxdKglhiEK1KDBw5fdgOZOzbJ6g
         85voC2pGfWh4SFJ0hPYd2zutfxc6P/+XBte/F2HuNHEoGaltNKE8SPN8NbF9wtn6ed3t
         ccbtoDqZaXeuVg7XNNYSF+QI1/09SwxhlYWAOFUxcwxVc6RufMcD2fmakpNbIRA4GZg5
         5XeoUKrwaAMKDFHpL+0e7TYKXvXaKgTFwd3UvfdeK1QXPP8ZBmQW/QjLf1aM7xzHM9c+
         hIAA==
X-Gm-Message-State: APuU4Z/rgFr6fXDci9S30sjoHEY5PoYRe8WarM3BF7avQR6pbuA1MKwC
	r5Dwjd/EaTgoeoYu8tll9LZKoJFQbP1hiBiFoAkiZmV1NF+hBvKD1QyTsuQ8T9caY/wAZDq1/TK
	50/OdJgig0Fs9mudm68P6uePsznMLeh7BJaVFjYqIVITSvtAdRqeNMJ4=
X-Gm-Gg: AZFdTZctG8lq4eK5h7LA5+RCuFJxiaDOUJhqcn24SkXXoIHdAngeJc0VXxyPYvMAkqj
	kNMpW9CABx39c17zLCl+MNlx18mIOC+dErZgeqQv22OeBly4dyQCVgzWz0rSeX5LmqeUlUChlPA
	1arDPD5SMLDRFm6niEiPmf2drVedSjCYy1QAX+vcMaGSD3zNiMF9GmSLL/rl04IE2iDTjfaD2eg
	pd0HqKsH14KkfEFpuLkxSw8+Vob0uo/v5P50hXN6YGj/JRoJuUCDjVUTetIOUB2G5MNlX6Yc14K
	BxFaMINTVyeEy/Zrfc8V5AVArcSGD87qc/CXxmlxK1HLdtbPJ5ZyMHvHz1sQ8PQifhb7Y9Iyel6
	jP5FM3axzSQ5upsEwhKaRIGF+20gIB9/j0PAeUgoC7p9Dw+3FyxHxcAi7BWBN90JB3ukRKnKE/x
	ADsBdmPyVEZxQX+gYW
X-Received: by 2002:a17:907:ea8e:b0:c49:a235:8e0c with SMTP id
 a640c23a62f3a-c513aadb22dmr2791555466b.22.1796114982089; Tue, 01 Dec 2026
 00:49:42 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-ina4230-v6-0-6b389e3b48bd@flipper.net>
 <20261201-ina4230-v6-2-6b389e3b48bd@flipper.net> <sashiko-outbox-242857@kernel.org>
In-Reply-To: <sashiko-outbox-242857@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 12:49:32 +0400
X-Gm-Features: Aa3M54pGpwRwvaUAN8Gm_M3Ty9RpvmCBAsQVnx_635-A_DdA521lLe6q-N7nqsg
Message-ID: <CAKTNdwGraDoFei71HYEmEP_+eOXa-E71ZP52b31K2=-XUSG6Kg@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] hwmon: Add support for TI INA4230 power monitor
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:37=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] hwmon: ina4230: missing regcache_mark_dirty() in
>   ina4230_restore()
> - [Medium] hwmon: ina4230: wrong regcache error assumption in
>   ina4230_write_enable()
> - [Medium] hwmon: (ina4230) missing power-down in ina4230_suspend() and
>   destructive reset in ina4230_resume()
> - [Low] hwmon: ina4230: duplicate dev_err_probe() and DT-only regulator
>   enable
> - [Low] hwmon: ina4230: positional initializer in struct i2c_device_id
>   table

All findings seem valid, I will address them in the next version. Thanks bo=
t.

Best regards,
Alexey
